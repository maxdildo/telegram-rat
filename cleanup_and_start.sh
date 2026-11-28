#!/data/data/com.termux/files/usr/bin/bash

# Telegram RAT Bot - Complete Cleanup and Restart
# Убивает ВСЕ процессы Python и перезапускает бота

echo "╔═══════════════════════════════════════════════════╗"
echo "║   Telegram RAT - Complete Cleanup & Restart      ║"
echo "╚═══════════════════════════════════════════════════╝"
echo ""

# Step 1: Kill ALL Python processes
echo "[1/6] Killing ALL Python processes..."
pkill -9 -f python
pkill -9 -f bot_server
sleep 2

# Double check and kill by PID if needed
if pgrep -f python > /dev/null; then
    echo "⚠ Found remaining Python processes. Killing by PID..."
    ps aux | grep python | grep -v grep | awk '{print $2}' | xargs kill -9 2>/dev/null
    sleep 2
fi

# Triple check
if pgrep -f python > /dev/null; then
    echo "❌ Failed to kill all processes. Manual intervention needed:"
    ps aux | grep python
    echo ""
    echo "Run manually: kill -9 PID_NUMBER"
    exit 1
else
    echo "✓ All Python processes killed"
fi

# Step 2: Wait for Telegram API
echo ""
echo "[2/6] Waiting 10 seconds for Telegram API to release..."
sleep 10
echo "✓ Wait complete"

# Step 3: Update code
echo ""
echo "[3/6] Updating code from GitHub..."
cd ~/telegram-rat || exit 1
git stash > /dev/null 2>&1
if git pull origin main; then
    echo "✓ Code updated"
else
    echo "❌ Git pull failed"
    exit 1
fi

# Step 4: Check dependencies
echo ""
echo "[4/6] Checking dependencies..."
python -c "import telegram" 2>/dev/null || pip install python-telegram-bot --upgrade -q
echo "✓ Dependencies OK"

# Step 5: Clean old files
echo ""
echo "[5/6] Cleaning old data..."
rm -f commands.json devices.json bot.log nohup.out 2>/dev/null
echo "✓ Old data cleaned"

# Step 6: Start bot
echo ""
echo "[6/6] Starting bot (foreground mode)..."
echo ""
echo "═══════════════════════════════════════════════════"
echo "  Bot starting... Press Ctrl+C to stop"
echo "  IMPORTANT: Keep this window open!"
echo "═══════════════════════════════════════════════════"
echo ""

python bot_server.py

# If stopped
echo ""
echo "═══════════════════════════════════════════════════"
echo "  Bot stopped"
echo "═══════════════════════════════════════════════════"
