<#
.SYNOPSIS
    Windows Debloat Toolkit engine. Applies or reverts an optimization profile.

.DESCRIPTION
    Every change is defined once in the tweak catalog below, together with the
    Windows default used as a fallback when reverting. Before a tweak is applied
    for the first time, its current value is saved to a backup file, so Revert
    puts back exactly what was there before (not a guess).

    You normally do not run this file directly. Use the .bat launchers in the
    profile folders, which ask for admin rights and call this script.

.PARAMETER Preset
    Gaming, Laptop or LowSpec.

.PARAMETER Action
    Apply (default), Revert or List.

.PARAMETER DryRun
    Show what would be changed without changing anything.

.PARAMETER Skip
    One or more tweak ids to leave out, e.g. -Skip network.nagle,apps.bloatware
    A group prefix works too: -Skip input skips every input.* tweak.

.PARAMETER Force
    Do not ask any questions (continue even if the restore point fails).

.PARAMETER LoadOnly
    For the automated tests only: load the tweak catalog and helper
    functions, then stop. Nothing is read from or written to the PC.

.EXAMPLE
    powershell -ExecutionPolicy Bypass -File WinOptimize.ps1 -Preset Gaming -DryRun
#>
[CmdletBinding()]
param(
    [Parameter(Mandatory = $true)]
    [ValidateSet('Gaming', 'Laptop', 'LowSpec')]
    [string]$Preset,

    [ValidateSet('Apply', 'Revert', 'List')]
    [string]$Action = 'Apply',

    [switch]$DryRun,
    [string[]]$Skip = @(),
    [switch]$SkipRestorePoint,
    [switch]$Force,
    [switch]$LoadOnly
)

Set-StrictMode -Version 2.0
$ErrorActionPreference = 'Stop'
$ToolkitVersion = '2.1.0'

# ---------------------------------------------------------------------------
# Paths and state
# ---------------------------------------------------------------------------
$StateDir   = Join-Path $env:ProgramData 'WinDebloatToolkit'
$BackupFile = Join-Path $StateDir 'backup.json'
$LogDir     = Join-Path $StateDir 'logs'

# Our own copy of Ultimate Performance uses a fixed GUID, so running the
# script twice never creates duplicate power plans and revert can delete it.
$UltimateSourceGuid = 'e9a42b02-d5df-448d-aa00-03f14749eb61'
$UltimateOwnGuid    = '3ff9831b-6f80-4830-8178-736cd4229e7b'
$HighPerfGuid       = '8c5e7fda-e8bf-4a96-9a85-cf8e46b6e3e8'
$BalancedGuid       = '381b4222-f694-41f0-9685-ff5bb260df2e'

$All = @('Gaming', 'Laptop', 'LowSpec')

# ---------------------------------------------------------------------------
# Output helpers
# ---------------------------------------------------------------------------
function Write-Info($m)  { Write-Host "    $m" -ForegroundColor Gray }
function Write-Ok($m)    { Write-Host "    [OK] $m" -ForegroundColor Green }
function Write-Warn2($m) { Write-Host "    [!]  $m" -ForegroundColor Yellow }
function Write-Fail($m)  { Write-Host "    [X]  $m" -ForegroundColor Red }
function Write-Title($m) {
    Write-Host ''
    Write-Host ('=' * 64) -ForegroundColor Cyan
    Write-Host "  $m" -ForegroundColor Cyan
    Write-Host ('=' * 64) -ForegroundColor Cyan
}

function Confirm-YesNo($Question) {
    if ($Force) { return $true }
    $a = Read-Host "$Question (y/N)"
    return ($a -match '^(y|yes|d|da)$')
}

function Test-HasBattery {
    try { return [bool](Get-CimInstance -ClassName Win32_Battery -ErrorAction Stop) }
    catch { return $false }
}

# ---------------------------------------------------------------------------
# Tweak constructors
# ---------------------------------------------------------------------------
function New-RegTweak {
    param($Id, $Presets, $Category, $Description, $Path, $Name, $Value,
          [string]$Kind = 'DWord', $Default = $null)
    [pscustomobject]@{ Id = $Id; Type = 'Reg'; Profiles = $Presets; Category = $Category
        Description = $Description; Path = $Path; Name = $Name; Value = $Value
        Kind = $Kind; Default = $Default }
}
# Several registry values that belong together (for example all of Chrome's
# AI policies). Each value's previous state is backed up and restored on its own.
function New-RegSetTweak {
    param($Id, $Presets, $Category, $Description, [object[]]$Values)
    [pscustomobject]@{ Id = $Id; Type = 'RegSet'; Profiles = $Presets; Category = $Category
        Description = $Description; Values = $Values }
}
function RegVal($Path, $Name, $Value, [string]$Kind = 'DWord') {
    [pscustomobject]@{ Path = $Path; Name = $Name; Value = $Value; Kind = $Kind }
}
function New-SvcTweak {
    param($Id, $Presets, $Category, $Description, $Name, $StartType, $Default)
    [pscustomobject]@{ Id = $Id; Type = 'Service'; Profiles = $Presets; Category = $Category
        Description = $Description; Name = $Name; StartType = $StartType; Default = $Default }
}
function New-TaskTweak {
    param($Id, $Presets, $Description, $Task)
    [pscustomobject]@{ Id = $Id; Type = 'Task'; Profiles = $Presets; Category = 'Telemetry tasks'
        Description = $Description; Task = $Task }
}
function New-CustomTweak {
    param($Id, $Presets, $Category, $Description, [scriptblock]$Capture,
          [scriptblock]$Apply, [scriptblock]$Revert)
    [pscustomobject]@{ Id = $Id; Type = 'Custom'; Profiles = $Presets; Category = $Category
        Description = $Description; Capture = $Capture; ApplyBlock = $Apply; RevertBlock = $Revert }
}

# ---------------------------------------------------------------------------
# Registry / service / task primitives
# ---------------------------------------------------------------------------
function Get-RegState($Path, $Name) {
    if (Test-Path -LiteralPath $Path) {
        $key = Get-Item -LiteralPath $Path
        $val = $key.GetValue($Name, $null, 'DoNotExpandEnvironmentNames')
        if ($null -ne $val) {
            return [pscustomobject]@{ Exists = $true; Value = $val; Kind = $key.GetValueKind($Name).ToString() }
        }
    }
    return [pscustomobject]@{ Exists = $false; Value = $null; Kind = $null }
}

function ConvertTo-RegValue($Value, $Kind) {
    switch ($Kind) {
        'Binary'      { return [byte[]]@($Value) }
        'MultiString' { return [string[]]@($Value) }
        'DWord'       { return [int]$Value }
        'QWord'       { return [long]$Value }
        default       { return [string]$Value }
    }
}

function Set-RegValue($Path, $Name, $Value, $Kind) {
    if (-not (Test-Path -LiteralPath $Path)) { New-Item -Path $Path -Force | Out-Null }
    New-ItemProperty -LiteralPath $Path -Name $Name -Value (ConvertTo-RegValue $Value $Kind) -PropertyType $Kind -Force | Out-Null
}

function Remove-RegValue($Path, $Name) {
    if (Test-Path -LiteralPath $Path) {
        Remove-ItemProperty -LiteralPath $Path -Name $Name -ErrorAction SilentlyContinue
    }
}

# Some newer Windows builds lock certain policy keys (for example the Widgets
# policy under ...\Policies\Microsoft\Dsh) so that even an administrator gets
# "access denied". That is not a failure of this toolkit: the setting is
# simply left as Windows has it.
function Test-ProtectedError($ErrorRecord) {
    $e = $ErrorRecord.Exception
    while ($null -ne $e) {
        if ($e -is [System.UnauthorizedAccessException] -or $e -is [System.Security.SecurityException]) { return $true }
        $e = $e.InnerException
    }
    return $false
}

function Restore-RegState($Path, $Name, $State) {
    if ($State.Exists) { Set-RegValue $Path $Name $State.Value $State.Kind }
    else { Remove-RegValue $Path $Name }
}

function Get-SvcState($Name) {
    $key = "HKLM:\SYSTEM\CurrentControlSet\Services\$Name"
    if (-not (Test-Path -LiteralPath $key)) { return [pscustomobject]@{ Exists = $false } }
    $p = Get-ItemProperty -LiteralPath $key
    $delayed = $false
    if ($p.PSObject.Properties['DelayedAutostart']) { $delayed = ($p.DelayedAutostart -eq 1) }
    $mode = switch ($p.Start) {
        2 { if ($delayed) { 'AutomaticDelayed' } else { 'Automatic' } }
        3 { 'Manual' }
        4 { 'Disabled' }
        default { 'Other' }
    }
    $svc = Get-Service -Name $Name -ErrorAction SilentlyContinue
    $running = ($null -ne $svc -and $svc.Status -eq 'Running')
    return [pscustomobject]@{ Exists = $true; StartType = $mode; Running = $running }
}

function Set-SvcStart($Name, $Mode) {
    $map = @{ Automatic = 'auto'; AutomaticDelayed = 'delayed-auto'; Manual = 'demand'; Disabled = 'disabled' }
    if (-not $map.ContainsKey($Mode)) { return }
    $out = & sc.exe config $Name start= $map[$Mode] 2>&1
    if ($LASTEXITCODE -ne 0) { throw "sc.exe could not change '$Name': $out" }
    if ($Mode -eq 'Disabled') { Stop-Service -Name $Name -Force -ErrorAction SilentlyContinue }
}

function Get-TaskByPath($Full) {
    $i = $Full.LastIndexOf('\')
    $path = $Full.Substring(0, $i + 1)
    $name = $Full.Substring($i + 1)
    return Get-ScheduledTask -TaskPath $path -TaskName $name -ErrorAction SilentlyContinue
}

# ---------------------------------------------------------------------------
# Power plan helpers
# ---------------------------------------------------------------------------
function Get-ActivePlanGuid {
    $out = (& powercfg /getactivescheme) -join ' '
    if ($out -match '([0-9a-fA-F]{8}-[0-9a-fA-F]{4}-[0-9a-fA-F]{4}-[0-9a-fA-F]{4}-[0-9a-fA-F]{12})') { return $Matches[1] }
    return $null
}
function Test-PlanExists($Guid) {
    return (((& powercfg /list) -join ' ') -match [regex]::Escape($Guid))
}
function Set-PlanFromSource($SourceGuid, $OwnGuid) {
    # Duplicate a hidden built-in plan under a fixed GUID (idempotent) and activate it.
    if (-not (Test-PlanExists $OwnGuid)) { & powercfg -duplicatescheme $SourceGuid $OwnGuid | Out-Null }
    if (Test-PlanExists $OwnGuid) { & powercfg -setactive $OwnGuid | Out-Null; return $true }
    return $false
}

# ---------------------------------------------------------------------------
# App list
# ---------------------------------------------------------------------------
$BloatCommon = @(
    'Microsoft.3DBuilder', 'Microsoft.Microsoft3DViewer', 'Microsoft.Print3D', 'Microsoft.MixedReality.Portal',
    'Microsoft.BingNews', 'Microsoft.BingWeather', 'Microsoft.BingFinance', 'Microsoft.BingSports',
    'Microsoft.BingSearch', 'Microsoft.News',
    'Microsoft.GetHelp', 'Microsoft.Getstarted', 'Microsoft.Messaging', 'Microsoft.OneConnect',
    'Microsoft.People', 'Microsoft.SkypeApp', 'Microsoft.Wallet', 'Microsoft.WindowsMaps',
    'Microsoft.MicrosoftOfficeHub', 'Microsoft.MicrosoftSolitaireCollection',
    'Microsoft.WindowsFeedbackHub', 'Microsoft.WindowsAlarms', 'Microsoft.WindowsSoundRecorder',
    'Microsoft.YourPhone', 'Microsoft.ZuneMusic', 'Microsoft.ZuneVideo',
    'Microsoft.MicrosoftStickyNotes', 'Microsoft.Todos', 'Microsoft.PowerAutomateDesktop',
    'Microsoft.549981C3F5F10',            # Cortana
    'Microsoft.Windows.DevHome',          # Dev Home (retired by Microsoft)
    'Microsoft.Copilot',                  # Copilot app (reinstall from Store if you use it)
    'MicrosoftCorporationII.MicrosoftFamily',
    'MicrosoftCorporationII.Windows365', # Windows App (Windows 365 / Cloud PC client)
    'MicrosoftTeams',                     # Teams (personal). Work Teams = MSTeams, NOT removed
    'Clipchamp.Clipchamp',
    'Disney.37853FC22B2CE',               # Disney+
    'king.com.CandyCrushSaga', 'king.com.CandyCrushSodaSaga',
    '7EE7776C.LinkedInForWindows',
    'Facebook.Facebook', 'BytedancePte.Ltd.TikTok'
)
# OEM extras: welcome screens, registration nags and promo apps only. Apps that
# control hardware (HP Power Manager, OMEN Command Center, Lenovo Vantage,
# Dell SupportAssist, MyASUS...) are deliberately NOT on this list.
$BloatOem = @(
    'AD2F1837.HPJumpStarts', 'AD2F1837.HPWelcome', 'AD2F1837.HPRegistration',
    'AD2F1837.HPConnectedMusic', 'AD2F1837.HPConnectedPhotopoweredbySnapfish',
    'AD2F1837.HPAIExperienceCenter',
    'AcerIncorporated.AcerRegistration',
    'DellInc.DellMobileConnect',          # discontinued by Dell
    'SAMSUNGELECTRONICSCO.LTD.SamsungWelcome', 'SAMSUNGELECTRONICSCO.LTD.Bixby'
)
# Low-spec also drops the Xbox overlay components (frees RAM; breaks Game Bar
# and Xbox sign-in inside some games - see README).
$BloatXbox = @(
    'Microsoft.Xbox.TCUI', 'Microsoft.XboxApp', 'Microsoft.XboxGameOverlay', 'Microsoft.XboxGamingOverlay',
    'Microsoft.XboxIdentityProvider', 'Microsoft.XboxSpeechToTextOverlay'
)

function Get-BloatList {
    if ($Preset -eq 'LowSpec') { return $BloatCommon + $BloatOem + $BloatXbox }
    return $BloatCommon + $BloatOem
}

# ---------------------------------------------------------------------------
# TWEAK CATALOG
# ---------------------------------------------------------------------------
$CDM  = 'HKCU:\Software\Microsoft\Windows\CurrentVersion\ContentDeliveryManager'
$ADV  = 'HKCU:\Software\Microsoft\Windows\CurrentVersion\Explorer\Advanced'
$MMSP = 'HKLM:\SOFTWARE\Microsoft\Windows NT\CurrentVersion\Multimedia\SystemProfile'
$GAMES = "$MMSP\Tasks\Games"
$EDGE   = 'HKLM:\SOFTWARE\Policies\Microsoft\Edge'
$CHROME = 'HKLM:\SOFTWARE\Policies\Google\Chrome'
$PAINT  = 'HKLM:\SOFTWARE\Microsoft\Windows\CurrentVersion\Policies\Paint'

$Catalog = @(
    # ---- Safety -----------------------------------------------------------
    (New-RegTweak 'restore.frequency' $All 'Safety' 'Allow a restore point even if one was made in the last 24h' `
        'HKLM:\SOFTWARE\Microsoft\Windows NT\CurrentVersion\SystemRestore' 'SystemRestorePointCreationFrequency' 0)

    # ---- Bloatware --------------------------------------------------------
    (New-CustomTweak 'apps.bloatware' $All 'Apps' 'Remove preinstalled bloatware apps, incl. Copilot, Windows App and OEM promo apps (Xbox kept, except on LowSpec)' `
        -Capture {
            $names = Get-BloatList
            $found = @()
            foreach ($n in $names) {
                if (Get-AppxPackage -Name $n -AllUsers -ErrorAction SilentlyContinue) { $found += $n }
            }
            return [pscustomobject]@{ Removed = $found }
        } `
        -Apply {
            $removed = 0
            foreach ($n in (Get-BloatList)) {
                $pkgs = @(Get-AppxPackage -Name $n -AllUsers -ErrorAction SilentlyContinue)
                foreach ($p in $pkgs) {
                    try { Remove-AppxPackage -Package $p.PackageFullName -AllUsers -ErrorAction Stop; $removed++ }
                    catch {
                        try { Remove-AppxPackage -Package $p.PackageFullName -ErrorAction Stop; $removed++ }
                        catch { Write-Warn2 "Could not remove $($p.Name): $($_.Exception.Message)" }
                    }
                }
                Get-AppxProvisionedPackage -Online -ErrorAction SilentlyContinue |
                    Where-Object { $_.DisplayName -eq $n } |
                    ForEach-Object { Remove-AppxProvisionedPackage -Online -PackageName $_.PackageName -ErrorAction SilentlyContinue | Out-Null }
            }
            Write-Info "$removed app package(s) removed."
        } `
        -Revert {
            param($State)
            if ($State -and @($State.Removed).Count -gt 0) {
                Write-Warn2 'Removed apps cannot be reinstalled automatically. Get the ones you want from the Microsoft Store:'
                foreach ($n in @($State.Removed)) { Write-Info " - $n" }
            }
        })

    # ---- Startup ----------------------------------------------------------
    (New-RegTweak 'startup.onedrive' $All 'Startup' 'Stop OneDrive from starting with Windows (same as Task Manager > Startup > Disable; OneDrive is NOT removed)' `
        'HKCU:\Software\Microsoft\Windows\CurrentVersion\Explorer\StartupApproved\Run' 'OneDrive' `
        ([byte[]](3, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0)) 'Binary')
    (New-RegTweak 'startup.edge-boost' $All 'Startup' 'Stop Edge preloading at sign-in (Startup Boost)' `
        'HKLM:\SOFTWARE\Policies\Microsoft\Edge' 'StartupBoostEnabled' 0)
    (New-RegTweak 'startup.edge-background' $All 'Startup' 'Stop Edge running in the background after it is closed' `
        'HKLM:\SOFTWARE\Policies\Microsoft\Edge' 'BackgroundModeEnabled' 0)
    (New-RegTweak 'startup.delay' @('Gaming') 'Startup' 'Remove the artificial delay before startup apps launch (SSD systems)' `
        'HKCU:\Software\Microsoft\Windows\CurrentVersion\Explorer\Serialize' 'StartupDelayInMSec' 0)

    # ---- Telemetry & privacy ---------------------------------------------
    (New-RegTweak 'telemetry.policy' $All 'Telemetry' 'Set diagnostic data to the minimum allowed' `
        'HKLM:\SOFTWARE\Policies\Microsoft\Windows\DataCollection' 'AllowTelemetry' 0)
    (New-SvcTweak 'telemetry.diagtrack' $All 'Telemetry' 'Disable Connected User Experiences and Telemetry service' 'DiagTrack' 'Disabled' 'Automatic')
    (New-SvcTweak 'telemetry.dmwappush' $All 'Telemetry' 'Disable WAP Push routing service (telemetry helper; not needed on home PCs)' 'dmwappushservice' 'Disabled' 'Manual')
    (New-RegTweak 'privacy.adid' $All 'Privacy' 'Turn off the advertising ID' `
        'HKCU:\Software\Microsoft\Windows\CurrentVersion\AdvertisingInfo' 'Enabled' 0 'DWord' 1)
    (New-RegTweak 'privacy.tailored' $All 'Privacy' 'Turn off "tailored experiences" based on diagnostic data' `
        'HKCU:\Software\Microsoft\Windows\CurrentVersion\Privacy' 'TailoredExperiencesWithDiagnosticDataEnabled' 0 'DWord' 1)
    (New-RegTweak 'privacy.feedback-freq' $All 'Privacy' 'Never ask for feedback' `
        'HKCU:\Software\Microsoft\Siuf\Rules' 'NumberOfSIUFInPeriod' 0)
    (New-RegTweak 'privacy.feedback-notif' $All 'Privacy' 'Hide feedback notifications' `
        'HKLM:\SOFTWARE\Policies\Microsoft\Windows\DataCollection' 'DoNotShowFeedbackNotifications' 1)
    (New-RegTweak 'privacy.activity-feed' $All 'Privacy' 'Turn off activity history (Timeline)' `
        'HKLM:\SOFTWARE\Policies\Microsoft\Windows\System' 'EnableActivityFeed' 0)
    (New-RegTweak 'privacy.activity-publish' $All 'Privacy' 'Do not record user activities' `
        'HKLM:\SOFTWARE\Policies\Microsoft\Windows\System' 'PublishUserActivities' 0)
    (New-RegTweak 'privacy.activity-upload' $All 'Privacy' 'Do not upload user activities' `
        'HKLM:\SOFTWARE\Policies\Microsoft\Windows\System' 'UploadUserActivities' 0)
    (New-RegTweak 'ai.recall' $All 'AI features' 'Turn off Recall snapshots (only exists on Copilot+ PCs)' `
        'HKLM:\SOFTWARE\Policies\Microsoft\Windows\WindowsAI' 'DisableAIDataAnalysis' 1)
    (New-RegTweak 'ai.copilot' $All 'AI features' 'Legacy Copilot sidebar policy (older Windows 11 builds; on 24H2+ the Copilot app removal in apps.bloatware does the work)' `
        'HKCU:\Software\Policies\Microsoft\Windows\WindowsCopilot' 'TurnOffWindowsCopilot' 1)
    (New-RegSetTweak 'ai.click-to-do' $All 'AI features' 'Turn off Click to Do (screen-reading AI actions, Copilot+ PCs only)' @(
        (RegVal 'HKCU:\Software\Policies\Microsoft\Windows\WindowsAI' 'DisableClickToDo' 1)
        (RegVal 'HKLM:\SOFTWARE\Policies\Microsoft\Windows\WindowsAI' 'DisableClickToDo' 1)))
    (New-SvcTweak 'ai.fabric-service' $All 'AI features' 'Windows AI service (WSAIFabricSvc) only starts when needed instead of at every boot' 'WSAIFabricSvc' 'Manual' 'Automatic')
    (New-RegTweak 'ai.notepad' $All 'AI features' 'Turn off AI in Notepad (Rewrite, Summarize)' `
        'HKLM:\SOFTWARE\Policies\WindowsNotepad' 'DisableAIFeatures' 1)
    (New-RegSetTweak 'ai.paint' $All 'AI features' 'Turn off AI in Paint (Cocreator, Image Creator, Generative fill/erase, background removal)' @(
        (RegVal $PAINT 'DisableCocreator' 1)
        (RegVal $PAINT 'DisableImageCreator' 1)
        (RegVal $PAINT 'DisableGenerativeFill' 1)
        (RegVal $PAINT 'DisableGenerativeErase' 1)
        (RegVal $PAINT 'DisableRemoveBackground' 1)))
    (New-RegSetTweak 'ai.edge' $All 'AI features' 'Turn off Copilot and AI features in Edge (sidebar, page reading, Compose, on-device AI model). Edge itself is untouched' @(
        (RegVal $EDGE 'HubsSidebarEnabled' 0)
        (RegVal $EDGE 'CopilotCDPPageContext' 0)
        (RegVal $EDGE 'CopilotPageContext' 0)
        (RegVal $EDGE 'EdgeEntraCopilotPageContext' 0)
        (RegVal $EDGE 'Microsoft365CopilotChatIconEnabled' 0)
        (RegVal $EDGE 'EdgeHistoryAISearchEnabled' 0)
        (RegVal $EDGE 'ComposeInlineEnabled' 0)
        (RegVal $EDGE 'NewTabPageBingChatEnabled' 0)
        (RegVal $EDGE 'GenAILocalFoundationalModelSettings' 1)))
    (New-RegSetTweak 'ai.chrome' $All 'AI features' 'Turn off Gemini and AI features in Chrome, and stop the ~4 GB on-device AI model download (no effect if Chrome is not installed)' @(
        (RegVal $CHROME 'GenAILocalFoundationalModelSettings' 1)
        (RegVal $CHROME 'GeminiSettings' 1)
        (RegVal $CHROME 'GeminiSparkSettings' 1)
        (RegVal $CHROME 'AIModeSettings' 1)
        (RegVal $CHROME 'ThirdPartyAiChatSettings' 1)
        (RegVal $CHROME 'SearchContentSharingSettings' 1)
        (RegVal $CHROME 'SmartTabSharingSettings' 1)
        (RegVal $CHROME 'ChromeSuggestionsSettings' 1)
        (RegVal $CHROME 'HelpMeWriteSettings' 2)
        (RegVal $CHROME 'HistorySearchSettings' 2)
        (RegVal $CHROME 'TabCompareSettings' 2)
        (RegVal $CHROME 'AutofillPredictionSettings' 2)
        (RegVal $CHROME 'FindAndFillWithGeminiSettings' 2)
        (RegVal $CHROME 'CreateThemesSettings' 2)
        (RegVal $CHROME 'DevToolsGenAiSettings' 2)
        (RegVal $CHROME 'VoiceTypingSettings' 2)))

    # ---- Telemetry scheduled tasks ---------------------------------------
    (New-TaskTweak 'task.compat-appraiser' $All 'Disable "Microsoft Compatibility Appraiser" task (CPU spikes after boot)' '\Microsoft\Windows\Application Experience\Microsoft Compatibility Appraiser')
    (New-TaskTweak 'task.program-data-updater' $All 'Disable "ProgramDataUpdater" task' '\Microsoft\Windows\Application Experience\ProgramDataUpdater')
    (New-TaskTweak 'task.ceip-consolidator' $All 'Disable CEIP "Consolidator" task' '\Microsoft\Windows\Customer Experience Improvement Program\Consolidator')
    (New-TaskTweak 'task.ceip-usb' $All 'Disable CEIP "UsbCeip" task' '\Microsoft\Windows\Customer Experience Improvement Program\UsbCeip')
    (New-TaskTweak 'task.disk-diag' $All 'Disable disk diagnostic data collector task' '\Microsoft\Windows\DiskDiagnostic\Microsoft-Windows-DiskDiagnosticDataCollector')
    (New-TaskTweak 'task.feedback-dm' $All 'Disable Feedback "DmClient" task' '\Microsoft\Windows\Feedback\Siuf\DmClient')
    (New-TaskTweak 'task.feedback-dm-scenario' $All 'Disable Feedback "DmClientOnScenarioDownload" task' '\Microsoft\Windows\Feedback\Siuf\DmClientOnScenarioDownload')

    # ---- Ads, suggestions & clutter --------------------------------------
    (New-RegTweak 'ads.start-suggestions' $All 'Ads' 'No suggested apps in Start' $CDM 'SystemPaneSuggestionsEnabled' 0 'DWord' 1)
    (New-RegTweak 'ads.silent-installs' $All 'Ads' 'Stop Windows silently installing promoted apps' $CDM 'SilentInstalledAppsEnabled' 0 'DWord' 1)
    (New-RegTweak 'ads.tips' $All 'Ads' 'No "tips and suggestions" notifications' $CDM 'SubscribedContent-338389Enabled' 0 'DWord' 1)
    (New-RegTweak 'ads.start-recs' $All 'Ads' 'No app suggestions in Start (338388)' $CDM 'SubscribedContent-338388Enabled' 0 'DWord' 1)
    (New-RegTweak 'ads.settings-suggest1' $All 'Ads' 'No suggested content in Settings (353694)' $CDM 'SubscribedContent-353694Enabled' 0 'DWord' 1)
    (New-RegTweak 'ads.settings-suggest2' $All 'Ads' 'No suggested content in Settings (353696)' $CDM 'SubscribedContent-353696Enabled' 0 'DWord' 1)
    (New-RegTweak 'ads.welcome' $All 'Ads' 'No "Welcome experience" after updates' $CDM 'SubscribedContent-310093Enabled' 0 'DWord' 1)
    (New-RegTweak 'ads.lockscreen-tips' $All 'Ads' 'No fun facts/tips on the lock screen' $CDM 'RotatingLockScreenOverlayEnabled' 0 'DWord' 1)
    (New-RegTweak 'ads.lockscreen-tips2' $All 'Ads' 'No lock screen tips (338387)' $CDM 'SubscribedContent-338387Enabled' 0 'DWord' 1)
    (New-RegTweak 'ads.soft-landing' $All 'Ads' 'No "get even more out of Windows" tips' $CDM 'SoftLandingEnabled' 0 'DWord' 1)
    (New-RegTweak 'ads.finish-setup' $All 'Ads' 'No "Let''s finish setting up your device" nag screen' `
        'HKCU:\Software\Microsoft\Windows\CurrentVersion\UserProfileEngagement' 'ScoobeSystemSettingEnabled' 0)
    (New-RegTweak 'ads.explorer-sync' $All 'Ads' 'No OneDrive/Microsoft 365 ads in File Explorer' $ADV 'ShowSyncProviderNotifications' 0 'DWord' 1)
    (New-RegTweak 'ads.start-iris' $All 'Ads' 'No promoted recommendations in Start' $ADV 'Start_IrisRecommendations' 0 'DWord' 1)
    (New-RegTweak 'search.bing' $All 'Search' 'Start menu search looks on this PC only (no Bing web results)' `
        'HKCU:\Software\Policies\Microsoft\Windows\Explorer' 'DisableSearchBoxSuggestions' 1)
    (New-RegTweak 'ui.widgets' $All 'Clutter' 'Turn off Widgets (news feed runs in the background)' `
        'HKLM:\SOFTWARE\Policies\Microsoft\Dsh' 'AllowNewsAndInterests' 0)
    (New-RegTweak 'ui.file-extensions' $All 'Clutter' 'Show file extensions (safer: you see "invoice.pdf.exe")' $ADV 'HideFileExt' 0 'DWord' 1)

    # ---- Background activity ---------------------------------------------
    (New-RegTweak 'bg.uwp-apps' $All 'Background' 'Stop Store apps running in the background' `
        'HKCU:\Software\Microsoft\Windows\CurrentVersion\BackgroundAccessApplications' 'GlobalUserDisabled' 1)
    (New-RegTweak 'bg.search-toggle' $All 'Background' 'Stop Search running as a background app' `
        'HKCU:\Software\Microsoft\Windows\CurrentVersion\Search' 'BackgroundAppGlobalToggle' 0)
    (New-RegTweak 'bg.delivery-optimization' $All 'Background' 'Windows Update downloads from Microsoft only, no uploading to other PCs (updates still work)' `
        'HKLM:\SOFTWARE\Policies\Microsoft\Windows\DeliveryOptimization' 'DODownloadMode' 0)
    (New-SvcTweak 'svc.maps' $All 'Services' 'Disable Downloaded Maps Manager' 'MapsBroker' 'Disabled' 'AutomaticDelayed')
    (New-SvcTweak 'svc.retaildemo' $All 'Services' 'Disable Retail Demo service' 'RetailDemo' 'Disabled' 'Manual')
    (New-SvcTweak 'svc.sysmain' @('LowSpec') 'Services' 'Disable SysMain/Superfetch (frees RAM and disk I/O on weak PCs)' 'SysMain' 'Disabled' 'Automatic')
    (New-SvcTweak 'svc.wsearch' @('LowSpec') 'Services' 'Windows Search indexer only starts when needed (search still works, just slower)' 'WSearch' 'Manual' 'AutomaticDelayed')
    (New-SvcTweak 'svc.pcasvc' @('LowSpec') 'Services' 'Program Compatibility Assistant only when needed' 'PcaSvc' 'Manual' 'Automatic')
    (New-SvcTweak 'svc.trkwks' @('LowSpec') 'Services' 'Distributed Link Tracking only when needed' 'TrkWks' 'Manual' 'Automatic')

    # ---- Gaming -----------------------------------------------------------
    (New-RegTweak 'game.dvr-capture' $All 'Gaming' 'Turn off Game Bar background recording' `
        'HKCU:\Software\Microsoft\Windows\CurrentVersion\GameDVR' 'AppCaptureEnabled' 0)
    (New-RegTweak 'game.dvr-enabled' $All 'Gaming' 'Turn off Game DVR' 'HKCU:\System\GameConfigStore' 'GameDVR_Enabled' 0 'DWord' 1)
    (New-RegTweak 'game.dvr-policy' $All 'Gaming' 'Turn off Game DVR (policy)' `
        'HKLM:\SOFTWARE\Policies\Microsoft\Windows\GameDVR' 'AllowGameDVR' 0)
    (New-RegTweak 'game.mode' @('Gaming', 'LowSpec') 'Gaming' 'Make sure Game Mode is ON' `
        'HKCU:\Software\Microsoft\GameBar' 'AutoGameModeEnabled' 1)
    (New-RegTweak 'game.hags' @('Gaming') 'Gaming' 'Hardware-accelerated GPU scheduling ON (needs a recent GPU + driver)' `
        'HKLM:\SYSTEM\CurrentControlSet\Control\GraphicsDrivers' 'HwSchMode' 2)
    (New-RegTweak 'game.sys-responsiveness' @('Gaming') 'Gaming' 'Reserve less CPU for background multimedia tasks (20% -> 10%)' `
        $MMSP 'SystemResponsiveness' 10 'DWord' 20)
    (New-RegTweak 'game.net-throttling' @('Gaming') 'Gaming' 'Turn off multimedia network throttling' `
        $MMSP 'NetworkThrottlingIndex' -1 'DWord' 10)   # -1 = 0xFFFFFFFF
    (New-RegTweak 'game.task-priority' @('Gaming') 'Gaming' 'Raise CPU priority of the Games scheduler class' $GAMES 'Priority' 6 'DWord' 2)
    (New-RegTweak 'game.task-category' @('Gaming') 'Gaming' 'Games scheduling category: High' $GAMES 'Scheduling Category' 'High' 'String' 'Medium')
    (New-RegTweak 'game.task-sfio' @('Gaming') 'Gaming' 'Games I/O priority: High' $GAMES 'SFIO Priority' 'High' 'String' 'Normal')
    (New-RegTweak 'input.mouse-speed' @('Gaming') 'Input' 'Turn off mouse acceleration ("Enhance pointer precision") - 1:1 aim' `
        'HKCU:\Control Panel\Mouse' 'MouseSpeed' '0' 'String' '1')
    (New-RegTweak 'input.mouse-t1' @('Gaming') 'Input' 'Mouse acceleration threshold 1 off' 'HKCU:\Control Panel\Mouse' 'MouseThreshold1' '0' 'String' '6')
    (New-RegTweak 'input.mouse-t2' @('Gaming') 'Input' 'Mouse acceleration threshold 2 off' 'HKCU:\Control Panel\Mouse' 'MouseThreshold2' '0' 'String' '10')

    (New-CustomTweak 'network.nagle' @('Gaming') 'Network' 'Turn off Nagle''s algorithm on physical network adapters only (Docker/Hyper-V/VPN adapters untouched)' `
        -Capture {
            $items = @()
            foreach ($a in @(Get-NetAdapter -Physical -ErrorAction SilentlyContinue)) {
                $p = "HKLM:\SYSTEM\CurrentControlSet\Services\Tcpip\Parameters\Interfaces\$($a.InterfaceGuid)"
                if (Test-Path -LiteralPath $p) {
                    $items += [pscustomobject]@{ Path = $p; Ack = (Get-RegState $p 'TcpAckFrequency'); NoDelay = (Get-RegState $p 'TCPNoDelay') }
                }
            }
            return [pscustomobject]@{ Interfaces = $items }
        } `
        -Apply {
            $n = 0
            foreach ($a in @(Get-NetAdapter -Physical -ErrorAction SilentlyContinue)) {
                $p = "HKLM:\SYSTEM\CurrentControlSet\Services\Tcpip\Parameters\Interfaces\$($a.InterfaceGuid)"
                if (Test-Path -LiteralPath $p) {
                    Set-RegValue $p 'TcpAckFrequency' 1 'DWord'
                    Set-RegValue $p 'TCPNoDelay' 1 'DWord'
                    $n++
                }
            }
            Write-Info "Applied to $n physical adapter(s)."
        } `
        -Revert {
            param($State)
            if ($State) {
                foreach ($i in @($State.Interfaces)) {
                    Restore-RegState $i.Path 'TcpAckFrequency' $i.Ack
                    Restore-RegState $i.Path 'TCPNoDelay' $i.NoDelay
                }
            } else {
                # No backup (e.g. you used the old v1 script): remove the tweak from every interface.
                Get-ChildItem 'HKLM:\SYSTEM\CurrentControlSet\Services\Tcpip\Parameters\Interfaces' | ForEach-Object {
                    Remove-ItemProperty -LiteralPath $_.PSPath -Name 'TcpAckFrequency' -ErrorAction SilentlyContinue
                    Remove-ItemProperty -LiteralPath $_.PSPath -Name 'TCPNoDelay' -ErrorAction SilentlyContinue
                }
            }
        })

    # ---- Power ------------------------------------------------------------
    (New-CustomTweak 'power.plan' @('Gaming', 'LowSpec') 'Power' 'Gaming: Ultimate Performance plan. LowSpec: High Performance (desktops only, skipped on laptops)' `
        -Capture { return [pscustomobject]@{ Previous = (Get-ActivePlanGuid) } } `
        -Apply {
            if (Test-HasBattery) { Write-Warn2 'Battery detected - keeping your current power plan (better for battery and heat).'; return }
            if ($Preset -eq 'Gaming') {
                if (Set-PlanFromSource $UltimateSourceGuid $UltimateOwnGuid) { Write-Info 'Ultimate Performance active.' }
                elseif (Set-PlanFromSource $HighPerfGuid $UltimateOwnGuid) { Write-Info 'Ultimate not available on this PC - High Performance active.' }
                else { Write-Warn2 'This PC does not allow extra power plans (Modern Standby). Left unchanged.' }
            } else {
                if (Set-PlanFromSource $HighPerfGuid $UltimateOwnGuid) { Write-Info 'High Performance active.' }
                else { Write-Warn2 'This PC does not allow extra power plans (Modern Standby). Left unchanged.' }
            }
        } `
        -Revert {
            param($State)
            $prev = $BalancedGuid
            if ($State -and $State.Previous -and $State.Previous -ne $UltimateOwnGuid -and (Test-PlanExists $State.Previous)) { $prev = $State.Previous }
            & powercfg -setactive $prev | Out-Null
            if (Test-PlanExists $UltimateOwnGuid) { & powercfg -delete $UltimateOwnGuid | Out-Null }
        })
    (New-RegTweak 'power.throttling' @('Gaming') 'Power' 'Turn off Power Throttling so Windows never parks game threads on slow cores (desktop profile only)' `
        'HKLM:\SYSTEM\CurrentControlSet\Control\Power\PowerThrottling' 'PowerThrottlingOff' 1)
    (New-CustomTweak 'power.hibernate' @('Gaming') 'Power' 'Turn off hibernation + Fast Startup on desktops (frees GBs of disk = RAM size, cleaner boots)' `
        -Capture {
            $s = Get-RegState 'HKLM:\SYSTEM\CurrentControlSet\Control\Power' 'HibernateEnabled'
            return [pscustomobject]@{ WasEnabled = ($s.Exists -and $s.Value -eq 1) }
        } `
        -Apply {
            if (Test-HasBattery) { Write-Warn2 'Battery detected - hibernation kept (laptops need it).'; return }
            & powercfg /hibernate off
        } `
        -Revert {
            param($State)
            if ($null -eq $State -or $State.WasEnabled) { & powercfg /hibernate on }
        })

    # ---- Visual effects ---------------------------------------------------
    (New-RegTweak 'fx.mode' $All 'Visual' 'Visual effects: custom "best performance" set' `
        'HKCU:\Software\Microsoft\Windows\CurrentVersion\Explorer\VisualEffects' 'VisualFXSetting' 2 'DWord' 0)
    (New-RegTweak 'fx.mask' $All 'Visual' 'Turn off window/menu animations and fades' `
        'HKCU:\Control Panel\Desktop' 'UserPreferencesMask' ([byte[]](0x90, 0x12, 0x03, 0x80, 0x10, 0, 0, 0)) 'Binary' `
        ([byte[]](0x9E, 0x1E, 0x07, 0x80, 0x12, 0, 0, 0)))
    (New-RegTweak 'fx.fonts' $All 'Visual' 'Keep smooth (ClearType) fonts so text stays readable' `
        'HKCU:\Control Panel\Desktop' 'FontSmoothing' '2' 'String' '2')
    (New-RegTweak 'fx.minimize' $All 'Visual' 'No minimize/maximize animation' `
        'HKCU:\Control Panel\Desktop\WindowMetrics' 'MinAnimate' '0' 'String' '1')
    (New-RegTweak 'fx.taskbar' $All 'Visual' 'No taskbar animations' $ADV 'TaskbarAnimations' 0 'DWord' 1)
    (New-RegTweak 'fx.peek' $All 'Visual' 'No Aero Peek' 'HKCU:\Software\Microsoft\Windows\DWM' 'EnableAeroPeek' 0)
    (New-RegTweak 'fx.menu-delay' $All 'Visual' 'Menus open faster (400ms -> 100ms)' `
        'HKCU:\Control Panel\Desktop' 'MenuShowDelay' '100' 'String' '400')

    # ---- Cleanup (one-way, nothing to revert) -----------------------------
    (New-CustomTweak 'cleanup.temp' $All 'Cleanup' 'Delete temporary files (files in use are skipped)' `
        -Capture { return $null } `
        -Apply {
            $before = 0; $paths = @($env:TEMP, (Join-Path $env:SystemRoot 'Temp'))
            foreach ($p in $paths) {
                if (Test-Path -LiteralPath $p) {
                    $files = @(Get-ChildItem -LiteralPath $p -Recurse -Force -File -ErrorAction SilentlyContinue)
                    $before += ($files | Measure-Object -Property Length -Sum).Sum
                    Get-ChildItem -LiteralPath $p -Force -ErrorAction SilentlyContinue |
                        Remove-Item -Recurse -Force -ErrorAction SilentlyContinue
                }
            }
            Write-Info ('About {0:N0} MB of temp files cleaned.' -f ($before / 1MB))
        } `
        -Revert { param($State) })
)

# ---------------------------------------------------------------------------
# Backup file
# ---------------------------------------------------------------------------
function Read-Backup {
    $h = @{}
    if (Test-Path -LiteralPath $BackupFile) {
        $obj = Get-Content -LiteralPath $BackupFile -Raw | ConvertFrom-Json
        foreach ($p in $obj.PSObject.Properties) { $h[$p.Name] = $p.Value }
    }
    return $h
}
function Save-Backup($h) {
    if (-not (Test-Path -LiteralPath $StateDir)) { New-Item -ItemType Directory -Path $StateDir -Force | Out-Null }
    $o = [ordered]@{}
    foreach ($k in ($h.Keys | Sort-Object)) { $o[$k] = $h[$k] }
    [pscustomobject]$o | ConvertTo-Json -Depth 8 | Set-Content -LiteralPath $BackupFile -Encoding UTF8
}

function Get-TweakState($t) {
    switch ($t.Type) {
        'Reg'     { return Get-RegState $t.Path $t.Name }
        'RegSet'  {
            $items = @()
            foreach ($v in $t.Values) { $items += [pscustomobject]@{ Path = $v.Path; Name = $v.Name; State = (Get-RegState $v.Path $v.Name) } }
            return [pscustomobject]@{ Values = $items }
        }
        'Service' { return Get-SvcState $t.Name }
        'Task'    {
            $task = Get-TaskByPath $t.Task
            if ($null -eq $task) { return [pscustomobject]@{ Exists = $false } }
            return [pscustomobject]@{ Exists = $true; Enabled = ($task.State -ne 'Disabled') }
        }
        'Custom'  { return (& $t.Capture) }
    }
}

function Invoke-ApplyTweak($t) {
    switch ($t.Type) {
        'Reg' { Set-RegValue $t.Path $t.Name $t.Value $t.Kind }
        'RegSet' { foreach ($v in $t.Values) { Set-RegValue $v.Path $v.Name $v.Value $v.Kind } }
        'Service' {
            if (-not (Get-SvcState $t.Name).Exists) { Write-Info "Service $($t.Name) not present on this PC - skipped."; return }
            Set-SvcStart $t.Name $t.StartType
        }
        'Task' {
            $task = Get-TaskByPath $t.Task
            if ($null -eq $task) { Write-Info 'Task not present on this PC - skipped.'; return }
            $task | Disable-ScheduledTask | Out-Null
        }
        'Custom' { & $t.ApplyBlock }
    }
}

function Invoke-RevertTweak($t, $State) {
    switch ($t.Type) {
        'Reg' {
            if ($null -ne $State) { Restore-RegState $t.Path $t.Name $State }
            elseif ($null -eq $t.Default) { Remove-RegValue $t.Path $t.Name }
            else { Set-RegValue $t.Path $t.Name $t.Default $t.Kind }
        }
        'RegSet' {
            # Every value in a set is a policy that does not exist by default,
            # so with no backup the value is simply removed.
            foreach ($v in $t.Values) {
                $saved = $null
                if ($null -ne $State) {
                    $saved = @($State.Values) | Where-Object { $_.Path -eq $v.Path -and $_.Name -eq $v.Name } | Select-Object -First 1
                }
                if ($null -ne $saved) { Restore-RegState $v.Path $v.Name $saved.State }
                else { Remove-RegValue $v.Path $v.Name }
            }
        }
        'Service' {
            if (-not (Get-SvcState $t.Name).Exists) { return }
            $mode = $t.Default; $running = $false
            if ($null -ne $State -and $State.Exists -and $State.StartType -ne 'Other') { $mode = $State.StartType; $running = $State.Running }
            Set-SvcStart $t.Name $mode
            if ($running -or ($null -eq $State -and $mode -like 'Automatic*')) { Start-Service -Name $t.Name -ErrorAction SilentlyContinue }
        }
        'Task' {
            $task = Get-TaskByPath $t.Task
            if ($null -eq $task) { return }
            if ($null -eq $State -or $State.Enabled) { $task | Enable-ScheduledTask | Out-Null }
        }
        'Custom' { & $t.RevertBlock $State }
    }
}

# Values written by the old v1 .bat scripts that v2 no longer sets.
function Invoke-LegacyCleanup {
    $fse = Get-RegState 'HKCU:\System\GameConfigStore' 'GameDVR_FSEBehaviorMode'
    if ($fse.Exists -and $fse.Value -eq 2) {
        Set-RegValue 'HKCU:\System\GameConfigStore' 'GameDVR_FSEBehaviorMode' 0 'DWord'
        Write-Info 'Re-enabled fullscreen optimizations (changed by the old v1 script).'
    }
    $run = 'HKCU:\Software\Microsoft\Windows\CurrentVersion\Run'
    $od = Get-RegState $run 'OneDrive'
    if ($od.Exists -and [string]::IsNullOrWhiteSpace([string]$od.Value)) {
        $exe = Join-Path $env:LOCALAPPDATA 'Microsoft\OneDrive\OneDrive.exe'
        if (-not (Test-Path -LiteralPath $exe)) { $exe = Join-Path ${env:ProgramFiles} 'Microsoft OneDrive\OneDrive.exe' }
        if (Test-Path -LiteralPath $exe) {
            Set-RegValue $run 'OneDrive' "`"$exe`" /background" 'String'
            Write-Info 'Restored the OneDrive startup entry blanked by the old v1 script.'
        } else {
            Remove-RegValue $run 'OneDrive'
        }
    }
}

# ---------------------------------------------------------------------------
# Restore point
# ---------------------------------------------------------------------------
function New-SafetyRestorePoint($Description) {
    Set-RegValue 'HKLM:\SOFTWARE\Microsoft\Windows NT\CurrentVersion\SystemRestore' 'SystemRestorePointCreationFrequency' 0 'DWord'
    try { Enable-ComputerRestore -Drive "$($env:SystemDrive)\" -ErrorAction Stop } catch { }
    try {
        Checkpoint-Computer -Description $Description -RestorePointType 'MODIFY_SETTINGS' -ErrorAction Stop
    } catch {
        Write-Warn2 "Checkpoint-Computer failed: $($_.Exception.Message)"
    }
    $last = Get-ComputerRestorePoint -ErrorAction SilentlyContinue | Sort-Object SequenceNumber | Select-Object -Last 1
    return ($null -ne $last -and $last.Description -eq $Description)
}

# ---------------------------------------------------------------------------
# Main
# ---------------------------------------------------------------------------
if ($LoadOnly) { return }

$Skip = @($Skip | ForEach-Object { $_ -split ',' } | ForEach-Object { $_.Trim() } | Where-Object { $_ })
function Test-Skipped($Id) {
    foreach ($s in $Skip) { if ($Id -eq $s -or $Id.StartsWith("$s.")) { return $true } }
    return $false
}
$tweaks = @($Catalog | Where-Object { $_.Profiles -contains $Preset -and -not (Test-Skipped $_.Id) })
$profileNames = @{ Gaming = 'Gaming (high-end desktop)'; Laptop = 'Laptop (balanced)'; LowSpec = 'Low-spec PC' }

if ($Action -eq 'List') {
    Write-Title "Tweaks in profile: $($profileNames[$Preset])"
    $tweaks | Format-Table -AutoSize -Wrap Id, Category, Description
    return
}

$isAdmin = ([Security.Principal.WindowsPrincipal][Security.Principal.WindowsIdentity]::GetCurrent()).IsInRole([Security.Principal.WindowsBuiltInRole]::Administrator)
if (-not $isAdmin -and -not $DryRun) {
    Write-Fail 'Run this as Administrator (right-click the .bat > Run as administrator).'
    exit 1
}

if (-not (Test-Path -LiteralPath $LogDir)) { New-Item -ItemType Directory -Path $LogDir -Force | Out-Null }
$logFile = Join-Path $LogDir ("{0}-{1}-{2:yyyyMMdd-HHmmss}.log" -f $Preset, $Action, (Get-Date))
try { Start-Transcript -LiteralPath $logFile -Force | Out-Null } catch { }

$mode = $Action
if ($DryRun) { $mode = "$Action (DRY RUN - nothing will be changed)" }
Write-Title "Windows Debloat Toolkit v$ToolkitVersion  |  $($profileNames[$Preset])  |  $mode"
$os = Get-CimInstance Win32_OperatingSystem
Write-Info "$($os.Caption) build $($os.BuildNumber)"
if ([int]$os.BuildNumber -lt 22000) { Write-Warn2 'This toolkit targets Windows 11. Most tweaks also work on Windows 10, but it is not tested there.' }
if ($Skip.Count -gt 0) { Write-Info "Skipping: $($Skip -join ', ')" }
Write-Info "Log file: $logFile"

# --- Restore point -----------------------------------------------------------
# Save the original restore-point frequency before New-SafetyRestorePoint changes it.
if ($Action -eq 'Apply' -and -not $DryRun) {
    $pre = Read-Backup
    if (-not $pre.ContainsKey('restore.frequency')) {
        $pre['restore.frequency'] = Get-RegState 'HKLM:\SOFTWARE\Microsoft\Windows NT\CurrentVersion\SystemRestore' 'SystemRestorePointCreationFrequency'
        Save-Backup $pre
    }
}
if (-not $DryRun -and -not $SkipRestorePoint) {
    $desc = "WinDebloatToolkit before $Action $Preset"
    Write-Host ''
    Write-Host '[*] Creating a System Restore point...' -ForegroundColor Cyan
    if (New-SafetyRestorePoint $desc) {
        Write-Ok "Restore point created: `"$desc`""
    } else {
        Write-Warn2 'Could not create a restore point (System Protection may be off, or this is a VM).'
        if (-not (Confirm-YesNo 'Continue WITHOUT a restore point? The backup file still allows Revert')) {
            Write-Info 'Stopped. Nothing was changed.'
            try { Stop-Transcript | Out-Null } catch { }
            exit 2
        }
    }
}

$backup = Read-Backup
$ok = 0; $failed = 0; $protected = 0; $i = 0; $n = $tweaks.Count
$protectedMsg = 'Windows protects this setting on this PC (access denied even for administrators) - left unchanged, nothing to undo.'

if ($Action -eq 'Apply') {
    foreach ($t in $tweaks) {
        $i++
        Write-Host ("[{0,2}/{1}] {2}" -f $i, $n, $t.Description)
        if ($DryRun) { continue }
        try {
            if ($t.Id -eq 'apps.bloatware' -and $backup.ContainsKey($t.Id)) {
                # Merge so the list of removed apps survives repeated runs.
                $new = & $t.Capture
                $merged = @(@($backup[$t.Id].Removed) + @($new.Removed) | Where-Object { $_ } | Sort-Object -Unique)
                $backup[$t.Id] = [pscustomobject]@{ Removed = $merged }
                Save-Backup $backup
            } elseif (-not $backup.ContainsKey($t.Id)) {
                $backup[$t.Id] = Get-TweakState $t
                Save-Backup $backup
            }
            Invoke-ApplyTweak $t
            $ok++
        } catch {
            if ($t.Type -eq 'Reg' -and (Test-ProtectedError $_)) {
                $protected++
                Write-Warn2 $protectedMsg
                # Nothing was written, so there is nothing for Revert to restore.
                if ($backup.ContainsKey($t.Id)) { $backup.Remove($t.Id); Save-Backup $backup }
            } else {
                $failed++
                Write-Fail $_.Exception.Message
            }
        }
    }
} else {
    $legacy = -not (Test-Path -LiteralPath $BackupFile)
    if ($legacy) { Write-Warn2 'No backup file found - reverting to Windows defaults instead.' }
    [array]::Reverse($tweaks)
    foreach ($t in $tweaks) {
        $i++
        Write-Host ("[{0,2}/{1}] Revert: {2}" -f $i, $n, $t.Description)
        if ($DryRun) { continue }
        try {
            $state = $null
            if ($backup.ContainsKey($t.Id)) { $state = $backup[$t.Id] }
            Invoke-RevertTweak $t $state
            if ($backup.ContainsKey($t.Id)) { $backup.Remove($t.Id); Save-Backup $backup }
            $ok++
        } catch {
            if ($t.Type -eq 'Reg' -and (Test-ProtectedError $_)) {
                $protected++
                Write-Warn2 $protectedMsg
                if ($backup.ContainsKey($t.Id)) { $backup.Remove($t.Id); Save-Backup $backup }
            } else {
                $failed++
                Write-Fail $_.Exception.Message
            }
        }
    }
    if (-not $DryRun) {
        Invoke-LegacyCleanup
        if ($backup.Count -eq 0 -and (Test-Path -LiteralPath $BackupFile)) {
            Rename-Item -LiteralPath $BackupFile -NewName ("backup-reverted-{0:yyyyMMdd-HHmmss}.json" -f (Get-Date))
        }
    }
}

Write-Title 'Finished'
if ($DryRun) {
    Write-Info "Dry run: $n change(s) listed, nothing was changed."
} else {
    Write-Ok "$ok change(s) done."
    if ($protected -gt 0) { Write-Info "$protected setting(s) are locked by Windows on this PC and were left as they are." }
    if ($failed -gt 0) { Write-Warn2 "$failed change(s) failed - see the messages above or the log file." }
    Write-Info "Backup of your original settings: $BackupFile"
    Write-Info "Log: $logFile"
    Write-Host ''
    Write-Host '    Restart the PC so every change takes effect.' -ForegroundColor Cyan
}
try { Stop-Transcript | Out-Null } catch { }
