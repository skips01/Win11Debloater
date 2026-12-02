@echo off
:: ============================================================
:: Windows Debloat Toolkit - create a System Restore point
:: Turns on System Protection for the system drive if needed,
:: removes the "one restore point per 24h" limit and creates a
:: restore point you can roll back to at any time.
:: ============================================================
setlocal
net session >nul 2>&1
if %errorLevel% neq 0 (
    echo Asking for administrator rights...
    powershell -NoProfile -Command "Start-Process -Verb RunAs -FilePath '%~f0'"
    exit /b
)

set "RPNAME=Manual restore point %date% %time:~0,5%"
echo Creating restore point "%RPNAME%" ...
reg add "HKLM\SOFTWARE\Microsoft\Windows NT\CurrentVersion\SystemRestore" /v SystemRestorePointCreationFrequency /t REG_DWORD /d 0 /f >nul
powershell -NoProfile -ExecutionPolicy Bypass -Command "try { Enable-ComputerRestore -Drive ($env:SystemDrive + '\') } catch {}; Checkpoint-Computer -Description $env:RPNAME -RestorePointType MODIFY_SETTINGS; Get-ComputerRestorePoint | Sort-Object SequenceNumber | Select-Object -Last 3 | Format-Table SequenceNumber, Description, @{n='Created';e={$_.ConvertToDateTime($_.CreationTime)}} -AutoSize"
echo.
echo If you see your restore point in the list above, you are safe.
echo To roll back later: Win+R, type rstrui, press Enter.
pause
