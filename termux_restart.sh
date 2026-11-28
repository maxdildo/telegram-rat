#!/data/data/com.termux/files/usr/bin/bash

# Kill all bot processes
echo "Killing all bot_server.py processes..."
pkill -9 -f bot_server.py
pkill -9 -f python

# Wait
sleep 2

# Check if killed
if pgrep -f bot_server.py > /dev/null; then
    echo "❌ Failed to kill processes"
    ps aux | grep bot_server
else
    echo "✓ All processes killed"
fi

# Update from git
echo ""
echo "Updating from GitHub..."
cd ~/telegram-rat

# Stash local changes
git stash

# Pull latest
git pull origin main

echo ""
echo "✓ Updated! Now run: python bot_server.py"
