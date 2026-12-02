@echo off
:: ============================================================
:: Windows Debloat Toolkit - main menu
:: ============================================================
setlocal
cd /d "%~dp0"
net session >nul 2>&1
if %errorLevel% neq 0 (
    echo Asking for administrator rights...
    powershell -NoProfile -Command "Start-Process -Verb RunAs -FilePath '%~f0'"
    exit /b
)
set "ENGINE=%~dp0engine\WinOptimize.ps1"

:menu
cls
echo ============================================================
echo                 WINDOWS DEBLOAT TOOLKIT
echo ============================================================
echo.
echo   OPTIMIZE
echo     1. Gaming    - desktop, at least: 6 cores (i5-8400 / R5 2600), 16 GB, SSD, GTX 1060
echo     2. Laptop    - any laptop (keeps battery and heat settings)
echo     3. Low-spec  - old or weak PC: 8 GB RAM or less, HDD, 4 cores or less
echo.
echo   PREVIEW (shows the list of changes, changes nothing)
echo     4. Preview Gaming      5. Preview Laptop      6. Preview Low-spec
echo.
echo   UNDO
echo     7. Revert Gaming       8. Revert Laptop       9. Revert Low-spec
echo.
echo     R. Create a restore point only
echo     Q. Quit
echo.
set "c="
set /p "c=Choose an option: "
if /i "%c%"=="1" set "P=Gaming"  & set "A=Apply"  & goto run
if /i "%c%"=="2" set "P=Laptop"  & set "A=Apply"  & goto run
if /i "%c%"=="3" set "P=LowSpec" & set "A=Apply"  & goto run
if /i "%c%"=="4" set "P=Gaming"  & set "A=List"   & goto run
if /i "%c%"=="5" set "P=Laptop"  & set "A=List"   & goto run
if /i "%c%"=="6" set "P=LowSpec" & set "A=List"   & goto run
if /i "%c%"=="7" set "P=Gaming"  & set "A=Revert" & goto run
if /i "%c%"=="8" set "P=Laptop"  & set "A=Revert" & goto run
if /i "%c%"=="9" set "P=LowSpec" & set "A=Revert" & goto run
if /i "%c%"=="R" call "%~dp0restore-point\Create-RestorePoint.bat" & goto menu
if /i "%c%"=="Q" exit /b
goto menu

:run
powershell -NoProfile -ExecutionPolicy Bypass -File "%ENGINE%" -Preset %P% -Action %A%
echo.
pause
goto menu
