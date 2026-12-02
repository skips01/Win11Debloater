@echo off
:: ============================================================
:: Windows Debloat Toolkit - Gaming (high-end desktop) - REVERT
:: Right-click > Run as administrator (or just double-click,
:: it will ask for admin rights by itself).
:: Extra options can be passed on the command line, e.g.
::   Revert-Gaming.bat -DryRun
::   Revert-Gaming.bat -Skip network.nagle,apps.bloatware
:: ============================================================
setlocal
set "ENGINE=%~dp0..\engine\WinOptimize.ps1"
if not exist "%ENGINE%" (
    echo Could not find engine\WinOptimize.ps1
    echo Keep the folder structure of the toolkit intact and try again.
    pause
    exit /b 1
)

net session >nul 2>&1
if %errorLevel% neq 0 (
    echo Asking for administrator rights...
    if "%~1"=="" (
        powershell -NoProfile -Command "Start-Process -Verb RunAs -FilePath '%~f0'"
    ) else (
        powershell -NoProfile -Command "Start-Process -Verb RunAs -FilePath '%~f0' -ArgumentList '%*'"
    )
    exit /b
)

echo ============================================================
echo   Gaming (high-end desktop) - REVERT (undo the optimizations)
echo   Your original settings are restored from the backup file.
echo ============================================================
echo.
pause

powershell -NoProfile -ExecutionPolicy Bypass -File "%ENGINE%" -Preset Gaming -Action Revert %*

echo.
pause
