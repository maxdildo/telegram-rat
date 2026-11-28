@echo off
title Dolphin RAT Bot
cd /d "%~dp0"
echo Starting Dolphin RAT Bot...
echo.
echo Bot will run in background (no console window)
echo Press any key to start...
pause > nul
pythonw.exe bot_unified.py
echo.
echo Bot started successfully!
echo Close this window anytime.
pause
