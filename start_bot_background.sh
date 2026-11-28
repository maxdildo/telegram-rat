#!/data/data/com.termux/files/usr/bin/bash

# Telegram RAT Bot - Background Startup Script
# Запускает бота в фоне через nohup

echo "╔═══════════════════════════════════════════════════╗"
echo "║   Telegram RAT - Background Bot Startup          ║"
echo "╚═══════════════════════════════════════════════════╝"
echo ""

# Step 1: Kill all existing processes
echo "[1/5] Killing existing bot processes..."
pkill -9 -f bot_server.py
pkill -9 -f python
sleep 3
echo "✓ All processes killed"

# Step 2: Wait for Telegram API
echo ""
echo "[2/5] Waiting for Telegram API to release..."
sleep 5
echo "✓ Wait complete"

# Step 3: Update code
echo ""
echo "[3/5] Updating code from GitHub..."
cd ~/telegram-rat || exit 1
git stash > /dev/null 2>&1
git pull origin main
echo "✓ Code updated"

# Step 4: Check dependencies
echo ""
echo "[4/5] Checking dependencies..."
python -c "import telegram" 2>/dev/null || pip install python-telegram-bot --upgrade
echo "✓ Dependencies OK"

# Step 5: Start bot in background
echo ""
echo "[5/5] Starting bot in background..."
nohup python bot_server.py > bot.log 2>&1 &
BOT_PID=$!

sleep 2

# Check if bot started
if ps -p $BOT_PID > /dev/null; then
    echo ""
    echo "═══════════════════════════════════════════════════"
    echo "  ✓ Bot started successfully in background!"
    echo "  PID: $BOT_PID"
    echo "═══════════════════════════════════════════════════"
    echo ""
    echo "Commands:"
    echo "  View logs:  tail -f ~/telegram-rat/bot.log"
    echo "  Stop bot:   pkill -f bot_server.py"
    echo "  Check PID:  ps aux | grep bot_server"
    echo ""
else
    echo "❌ Failed to start bot. Check bot.log for errors."
    exit 1
fi
