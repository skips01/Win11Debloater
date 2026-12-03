# Pester 5 tests for the tweak catalog and the backup/revert logic.
# Run from the repository root:  Invoke-Pester -Path tests
# The round-trip tests only touch a throwaway key under
# HKCU:\Software\WinDebloatToolkitTests and are skipped on non-Windows systems.

BeforeDiscovery {
    $script:OnWindows = [Environment]::OSVersion.Platform -eq 'Win32NT'
}

BeforeAll {
    $repo = Split-Path -Parent $PSScriptRoot
    . (Join-Path $repo 'engine\WinOptimize.ps1') -Preset Gaming -LoadOnly

    # Keep the real backup file out of reach.
    $StateDir   = Join-Path $TestDrive 'state'
    $BackupFile = Join-Path $StateDir 'backup.json'
    $TestKey    = 'HKCU:\Software\WinDebloatToolkitTests'

    $docIds = @(Select-String -LiteralPath (Join-Path $repo 'docs\TWEAKS.md') -Pattern '^\| `([a-z0-9.-]+)` \|' |
        ForEach-Object { $_.Matches[0].Groups[1].Value })

    # Apply a tweak, save the backup to disk, read it back, revert from it.
    function Invoke-RoundTrip($Tweak) {
        $state = Get-TweakState $Tweak
        Save-Backup @{ $Tweak.Id = $state }
        Invoke-ApplyTweak $Tweak
        $saved = (Read-Backup)[$Tweak.Id]
        Invoke-RevertTweak $Tweak $saved
    }
    function Get-TestValue($Name) { (Get-RegState $TestKey $Name) }
}

Describe 'Tweak catalog' {
    It 'loads without touching the PC and has tweaks' {
        @($Catalog).Count | Should -BeGreaterThan 50
    }

    It 'has unique ids' {
        $dupes = @($Catalog | Group-Object Id | Where-Object Count -gt 1 | ForEach-Object Name)
        $dupes | Should -BeNullOrEmpty
    }

    It 'uses "group.name" ids so a whole group can be skipped' {
        $bad = @($Catalog | Where-Object { $_.Id -notmatch '^[a-z]+\.[a-z0-9-]+$' } | ForEach-Object Id)
        $bad | Should -BeNullOrEmpty
    }

    It 'puts every tweak in at least one known profile' {
        $bad = @($Catalog | Where-Object {
            @($_.Profiles).Count -eq 0 -or @($_.Profiles | Where-Object { $_ -notin $All }).Count -gt 0
        } | ForEach-Object Id)
        $bad | Should -BeNullOrEmpty
    }

    It 'gives every tweak a description and a category' {
        $bad = @($Catalog | Where-Object { [string]::IsNullOrWhiteSpace($_.Description) -or [string]::IsNullOrWhiteSpace($_.Category) } | ForEach-Object Id)
        $bad | Should -BeNullOrEmpty
    }

    It 'only uses HKCU or HKLM registry paths and known value kinds' {
        $kinds = 'DWord', 'QWord', 'String', 'ExpandString', 'Binary', 'MultiString'
        $values = @()
        foreach ($t in $Catalog) {
            if ($t.Type -eq 'Reg') { $values += [pscustomobject]@{ Id = $t.Id; Path = $t.Path; Kind = $t.Kind } }
            if ($t.Type -eq 'RegSet') { foreach ($v in $t.Values) { $values += [pscustomobject]@{ Id = $t.Id; Path = $v.Path; Kind = $v.Kind } } }
        }
        $bad = @($values | Where-Object { $_.Path -notmatch '^HK(CU|LM):\\' -or $_.Kind -notin $kinds } | ForEach-Object Id)
        $bad | Should -BeNullOrEmpty
    }

    It 'has no duplicate values inside a registry set' {
        $bad = @($Catalog | Where-Object Type -eq 'RegSet' | Where-Object {
            $keys = @($_.Values | ForEach-Object { "$($_.Path)|$($_.Name)" })
            @($keys | Select-Object -Unique).Count -ne $keys.Count -or $keys.Count -eq 0
        } | ForEach-Object Id)
        $bad | Should -BeNullOrEmpty
    }

    It 'gives every service tweak a valid target and revert start type' {
        $modes = 'Automatic', 'AutomaticDelayed', 'Manual', 'Disabled'
        $bad = @($Catalog | Where-Object Type -eq 'Service' | Where-Object { $_.StartType -notin $modes -or $_.Default -notin $modes } | ForEach-Object Id)
        $bad | Should -BeNullOrEmpty
    }

    It 'gives every custom tweak a capture, apply and revert step' {
        $bad = @($Catalog | Where-Object Type -eq 'Custom' | Where-Object {
            $_.Capture -isnot [scriptblock] -or $_.ApplyBlock -isnot [scriptblock] -or $_.RevertBlock -isnot [scriptblock]
        } | ForEach-Object Id)
        $bad | Should -BeNullOrEmpty
    }

    It 'documents every tweak in docs/TWEAKS.md' {
        $missing = @($Catalog | Where-Object { $_.Id -notin $docIds } | ForEach-Object Id)
        $missing | Should -BeNullOrEmpty
    }

    It 'has no rows in docs/TWEAKS.md for tweaks that no longer exist' {
        $ids = @($Catalog | ForEach-Object Id)
        $stale = @($docIds | Where-Object { $_ -notin $ids })
        $stale | Should -BeNullOrEmpty
    }
}

Describe 'Settings locked by Windows' {
    It 'recognises access denied as a locked setting' {
        $ex = New-Object System.UnauthorizedAccessException 'Attempted to perform an unauthorized operation.'
        $rec = New-Object System.Management.Automation.ErrorRecord $ex, 'test', 'PermissionDenied', $null
        Test-ProtectedError $rec | Should -BeTrue
    }

    It 'recognises access denied wrapped in another error' {
        $inner = New-Object System.UnauthorizedAccessException 'denied'
        $ex = New-Object System.Management.Automation.RuntimeException 'outer', $inner
        $rec = New-Object System.Management.Automation.ErrorRecord $ex, 'test', 'PermissionDenied', $null
        Test-ProtectedError $rec | Should -BeTrue
    }

    It 'does not hide other errors' {
        $ex = New-Object System.InvalidOperationException 'something else'
        $rec = New-Object System.Management.Automation.ErrorRecord $ex, 'test', 'InvalidOperation', $null
        Test-ProtectedError $rec | Should -BeFalse
    }
}

Describe 'Backup and revert round trip' -Skip:(-not $OnWindows) {
    BeforeEach {
        Remove-Item -LiteralPath $TestKey -Recurse -Force -ErrorAction SilentlyContinue
        Remove-Item -LiteralPath $BackupFile -Force -ErrorAction SilentlyContinue
    }
    AfterAll {
        Remove-Item -LiteralPath $TestKey -Recurse -Force -ErrorAction SilentlyContinue
    }

    It 'removes a value that did not exist before' {
        $t = New-RegTweak 'test.absent' $All 'Test' 'test' $TestKey 'Absent' 1
        Invoke-RoundTrip $t
        (Get-TestValue 'Absent').Exists | Should -BeFalse
    }

    It 'puts back the exact previous DWord value' {
        Set-RegValue $TestKey 'Dword' 5 'DWord'
        $t = New-RegTweak 'test.dword' $All 'Test' 'test' $TestKey 'Dword' 0 'DWord' 1
        Invoke-RoundTrip $t
        $s = Get-TestValue 'Dword'
        $s.Value | Should -Be 5
        $s.Kind  | Should -Be 'DWord'
    }

    It 'puts back String and Binary values unchanged' {
        Set-RegValue $TestKey 'Str' 'hello' 'String'
        Set-RegValue $TestKey 'Bin' ([byte[]](0x9E, 0x1E, 0x07, 0x80)) 'Binary'
        Invoke-RoundTrip (New-RegTweak 'test.str' $All 'Test' 'test' $TestKey 'Str' '0' 'String')
        Invoke-RoundTrip (New-RegTweak 'test.bin' $All 'Test' 'test' $TestKey 'Bin' ([byte[]](0, 0, 0, 0)) 'Binary')
        (Get-TestValue 'Str').Value | Should -Be 'hello'
        $bin = Get-TestValue 'Bin'
        $bin.Kind | Should -Be 'Binary'
        (@($bin.Value) -join ',') | Should -Be '158,30,7,128'
    }

    It 'falls back to the Windows default when there is no backup' {
        $t = New-RegTweak 'test.default' $All 'Test' 'test' $TestKey 'Def' 0 'DWord' 1
        Invoke-ApplyTweak $t
        Invoke-RevertTweak $t $null
        (Get-TestValue 'Def').Value | Should -Be 1
    }

    It 'restores each value of a registry set on its own' {
        Set-RegValue $TestKey 'Kept' 7 'DWord'
        $t = New-RegSetTweak 'test.set' $All 'Test' 'test' @(
            (RegVal $TestKey 'Kept' 1)
            (RegVal $TestKey 'New' 1))
        Invoke-RoundTrip $t
        (Get-TestValue 'Kept').Value | Should -Be 7
        (Get-TestValue 'New').Exists | Should -BeFalse
    }

    It 'applies every value of a registry set' {
        $t = New-RegSetTweak 'test.set2' $All 'Test' 'test' @(
            (RegVal $TestKey 'A' 1)
            (RegVal $TestKey 'B' 2))
        Invoke-ApplyTweak $t
        (Get-TestValue 'A').Value | Should -Be 1
        (Get-TestValue 'B').Value | Should -Be 2
    }

    It 'removes a registry set when there is no backup' {
        $t = New-RegSetTweak 'test.set3' $All 'Test' 'test' @((RegVal $TestKey 'C' 1))
        Invoke-ApplyTweak $t
        Invoke-RevertTweak $t $null
        (Get-TestValue 'C').Exists | Should -BeFalse
    }

    It 'keeps earlier backups when a new one is added' {
        Save-Backup @{ 'a.one' = (Get-TestValue 'X') }
        $b = Read-Backup
        $b['b.two'] = (Get-TestValue 'Y')
        Save-Backup $b
        @((Read-Backup).Keys | Sort-Object) | Should -Be @('a.one', 'b.two')
    }
}
