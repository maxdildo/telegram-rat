#!/data/data/com.termux/files/usr/bin/bash

# Telegram RAT Bot - Complete Cleanup and Restart
# Убивает ВСЕ процессы Python и перезапускает бота

echo "╔═══════════════════════════════════════════════════╗"
echo "║   Telegram RAT - Complete Cleanup & Restart      ║"
echo "╚═══════════════════════════════════════════════════╝"
echo ""

# Step 1: Kill ALL Python processes (multiple methods)
echo "[1/6] Killing ALL Python processes (hard kill)..."
killall -9 python python3 python3.14 2>/dev/null
pkill -9 -f python 2>/dev/null
pkill -9 -f bot_server 2>/dev/null
pkill -9 -f telegram 2>/dev/null
sleep 3

# Kill by PID
ps aux | grep -E "(python|bot_server|telegram)" | grep -v grep | awk '{print $2}' | xargs -r kill -9 2>/dev/null
sleep 2

# Final check
if pgrep -f python > /dev/null; then
    echo "❌ Python processes still running:"
    ps aux | grep python | grep -v grep
    echo ""
    echo "⚠ Run: killall -9 python && exit"
    echo "Then close and reopen Termux"
    exit 1
else
    echo "✓ All Python processes killed"
fi

# Step 2: Wait LONGER for Telegram API
echo ""
echo "[2/6] Waiting 15 seconds for Telegram API to fully release..."
sleep 15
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

# Step 5: Clean ALL old files and locks
echo ""
echo "[5/6] Cleaning ALL old data and locks..."
rm -f commands.json devices.json bot.log nohup.out 2>/dev/null
rm -f /tmp/*.lock 2>/dev/null
rm -rf __pycache__/ 2>/dev/null
echo "✓ Old data cleaned"

# Step 6: One more check before start
echo ""
echo "[6/6] Final check and starting bot..."
if pgrep -f "bot_server\|python.*telegram" > /dev/null; then
    echo "❌ Found active bot process. Cannot start."
    echo "Run: killall -9 python && exit"
    echo "Then restart Termux"
    exit 1
fi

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
