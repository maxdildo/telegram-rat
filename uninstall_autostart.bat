@echo off
REM Telegram RAT Client - Auto-start uninstaller
REM Removes Dolphin.exe from Windows startup

echo ========================================
echo   Telegram RAT - Auto-start Uninstaller
echo ========================================
echo.

echo [1/3] Removing startup shortcut...

set "STARTUP_FOLDER=%APPDATA%\Microsoft\Windows\Start Menu\Programs\Startup"
set "SHORTCUT_PATH=%STARTUP_FOLDER%\WindowsDefender.lnk"

if exist "%SHORTCUT_PATH%" (
    del "%SHORTCUT_PATH%"
    echo [OK] Startup shortcut removed
) else (
    echo [INFO] No startup shortcut found
)

echo.
echo [2/3] Removing registry entry...

reg delete "HKCU\Software\Microsoft\Windows\CurrentVersion\Run" /v "WindowsDefender" /f >nul 2>&1

if %errorlevel% equ 0 (
    echo [OK] Registry entry removed
) else (
    echo [INFO] No registry entry found
)

echo.
echo [3/3] Stopping running processes...

taskkill /F /IM Dolphin.exe >nul 2>&1

if %errorlevel% equ 0 (
    echo [OK] Dolphin.exe stopped
) else (
    echo [INFO] Dolphin.exe not running
)

echo.
echo ========================================
echo   Uninstallation Complete!
echo ========================================
echo.
echo Auto-start has been removed.
echo Dolphin.exe will NOT start automatically on next login.
echo.
pause
