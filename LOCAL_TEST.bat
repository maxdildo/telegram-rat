@echo off
title LOCAL TEST - Telegram RAT
color 0A
cd /d "%~dp0"

echo ========================================
echo   LOCAL TEST - Telegram RAT System
echo ========================================
echo.
echo This will start BOTH server and client locally
echo for testing purposes.
echo.
echo [1] Server will run in this window
echo [2] Client will run in a separate window
echo.
pause

echo.
echo Starting SERVER (bot_server.py)...
start "RAT Server" cmd /k "python bot_server.py"
timeout /t 3 /nobreak > nul

echo Starting CLIENT (client.py)...
start "RAT Client" cmd /k "python client.py"

echo.
echo ========================================
echo   Both components started!
echo ========================================
echo.
echo Server: Check the "RAT Server" window
echo Client: Check the "RAT Client" window
echo.
echo Test by sending commands via Telegram bot.
echo.
echo Press any key to view status...
pause > nul

:menu
cls
echo ========================================
echo   LOCAL TEST - Control Menu
echo ========================================
echo.
echo [1] View commands.json
echo [2] View devices.json
echo [3] Clear commands.json
echo [4] Clear devices.json
echo [5] Stop ALL (server + client)
echo [6] Exit menu
echo.
choice /c 123456 /n /m "Select option: "

if errorlevel 6 goto end
if errorlevel 5 goto killall
if errorlevel 4 goto cleardevices
if errorlevel 3 goto clearcommands
if errorlevel 2 goto viewdevices
if errorlevel 1 goto viewcommands

:viewcommands
cls
echo ======== commands.json ========
if exist commands.json (
    type commands.json
) else (
    echo File not found!
)
echo.
pause
goto menu

:viewdevices
cls
echo ======== devices.json ========
if exist devices.json (
    type devices.json
) else (
    echo File not found!
)
echo.
pause
goto menu

:clearcommands
echo Clearing commands.json...
echo {} > commands.json
echo Done!
timeout /t 2 > nul
goto menu

:cleardevices
echo Clearing devices.json...
echo {} > devices.json
echo Done!
timeout /t 2 > nul
goto menu

:killall
echo.
echo Stopping all Python processes...
taskkill /F /IM python.exe /T 2>nul
taskkill /F /IM pythonw.exe /T 2>nul
echo.
echo All processes stopped!
timeout /t 2 > nul
goto menu

:end
echo.
echo Exiting menu...
echo Note: Server and Client are still running!
echo Use option [5] to stop them.
echo.
pause
exit
