#!/data/data/com.termux/files/usr/bin/bash

# Telegram RAT Bot - Termux Startup Script
# Убивает старые процессы, обновляет код, запускает бота

echo "╔═══════════════════════════════════════════════════╗"
echo "║   Telegram RAT - Termux Bot Startup              ║"
echo "╚═══════════════════════════════════════════════════╝"
echo ""

# Step 1: Kill all existing processes
echo "[1/5] Killing existing bot processes..."
pkill -9 -f bot_server.py
pkill -9 -f python
sleep 2

# Check if killed
if pgrep -f bot_server.py > /dev/null; then
    echo "❌ Failed to kill processes. Trying harder..."
    ps aux | grep bot_server | grep -v grep | awk '{print $2}' | xargs kill -9 2>/dev/null
    sleep 2
else
    echo "✓ All processes killed"
fi

# Step 2: Wait for Telegram API to release getUpdates
echo ""
echo "[2/5] Waiting 5 seconds for Telegram API to release..."
sleep 5
echo "✓ Wait complete"

# Step 3: Update code from GitHub
echo ""
echo "[3/5] Updating code from GitHub..."
cd ~/telegram-rat || exit 1

# Stash local changes
git stash > /dev/null 2>&1

# Pull latest
if git pull origin main; then
    echo "✓ Code updated successfully"
else
    echo "❌ Git pull failed. Check your internet connection."
    exit 1
fi

# Step 4: Check dependencies
echo ""
echo "[4/5] Checking dependencies..."
if python -c "import telegram" 2>/dev/null; then
    echo "✓ python-telegram-bot installed"
else
    echo "⚠ Installing python-telegram-bot..."
    pip install python-telegram-bot --upgrade
fi

# Step 5: Start bot
echo ""
echo "[5/5] Starting bot..."
echo ""
echo "═══════════════════════════════════════════════════"
echo "  Bot starting... Press Ctrl+C to stop"
echo "═══════════════════════════════════════════════════"
echo ""

# Start bot with logging
python bot_server.py

# If bot stops
echo ""
echo "═══════════════════════════════════════════════════"
echo "  Bot stopped"
echo "═══════════════════════════════════════════════════"
