@echo off
chcp 65001 >nul
title Telegram RAT - Test Bot
color 0A

echo ╔═══════════════════════════════════════════════════╗
echo ║   Telegram RAT - Bot Testing Suite               ║
echo ╚═══════════════════════════════════════════════════╝
echo.

:MENU
echo ═══════════════════════════════════════════════════
echo  Select Test:
echo ═══════════════════════════════════════════════════
echo  1. Start Bot Server (Full Mode)
echo  2. Start Client (Dolphin.exe)
echo  3. Test DJ Effects
echo  4. Test File Runner
echo  5. Install DJ Dependencies
echo  6. Rebuild Dolphin.exe
echo  7. Kill All Processes
echo  8. Exit
echo ═══════════════════════════════════════════════════
echo.

set /p choice="Enter choice (1-8): "

if "%choice%"=="1" goto START_BOT
if "%choice%"=="2" goto START_CLIENT
if "%choice%"=="3" goto TEST_DJ
if "%choice%"=="4" goto TEST_FILES
if "%choice%"=="5" goto INSTALL_DEPS
if "%choice%"=="6" goto REBUILD_EXE
if "%choice%"=="7" goto KILL_ALL
if "%choice%"=="8" goto EXIT

echo Invalid choice!
timeout /t 2 >nul
cls
goto MENU

:START_BOT
echo.
echo [+] Starting Bot Server...
echo.
start "Bot Server" cmd /k "cd /d M:\omni\telegram_rat && python bot_server.py"
echo [✓] Bot server started in new window
timeout /t 2 >nul
cls
goto MENU

:START_CLIENT
echo.
echo [+] Starting Client (Dolphin.exe)...
echo.
start "" "%~dp0dist\Dolphin.exe"
echo [✓] Dolphin.exe started
timeout /t 2 >nul
cls
goto MENU

:TEST_DJ
echo.
echo [+] Testing DJ Effects...
echo.
echo Testing available DJ effects:
echo  - Volume Control (Up/Down)
echo  - Mute/Unmute
echo  - Play Sounds (Beep, Alert, Horn, Error, System)
echo  - Set Volume (0%% - 100%%)
echo  - Text to Speech
echo  - 🔴 DISABLE ALL (Mute + 0%% volume)
echo  - 🟢 ENABLE ALL (Unmute + 50%% volume)
echo.
echo Required libraries: pycaw, comtypes, pyttsx3
echo.
python -c "import pycaw; import comtypes; import pyttsx3; print('[✓] All DJ dependencies installed')" 2>nul || echo [✗] Missing dependencies! Run option 5 to install
echo.
pause
cls
goto MENU

:TEST_FILES
echo.
echo [+] Testing File Runner...
echo.
echo Target directory: C:\Program Files\WindowsDefender\
echo.
if exist "C:\Program Files\WindowsDefender\" (
    echo [✓] Target directory exists
    dir /b "C:\Program Files\WindowsDefender\" 2>nul
) else (
    echo [✗] Target directory not found
)
echo.
pause
cls
goto MENU

:INSTALL_DEPS
echo.
echo [+] Installing DJ Effect Dependencies...
echo.
python -m pip install pycaw comtypes pyttsx3
echo.
echo [✓] Installation complete
timeout /t 3
cls
goto MENU

:REBUILD_EXE
echo.
echo [+] Rebuilding Dolphin.exe...
echo.
echo [1] Killing old processes...
powershell.exe -Command "Stop-Process -Name Dolphin -Force -ErrorAction SilentlyContinue"
timeout /t 2 >nul

echo [2] Building new exe...
python -m PyInstaller --onefile --noconsole --icon=NONE --name=Dolphin --add-data "config.json;." client.py

if exist "dist\Dolphin.exe" (
    echo.
    echo [✓] Dolphin.exe built successfully!
    echo Location: %~dp0dist\Dolphin.exe
) else (
    echo.
    echo [✗] Build failed!
)
echo.
pause
cls
goto MENU

:KILL_ALL
echo.
echo [+] Killing all processes...
echo.
taskkill /F /IM python.exe 2>nul
taskkill /F /IM Dolphin.exe 2>nul
echo [✓] All processes killed
timeout /t 2
cls
goto MENU

:EXIT
echo.
echo [+] Exiting...
exit

