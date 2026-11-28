#!/data/data/com.termux/files/usr/bin/bash

# Telegram RAT Bot - Stop Script
# Останавливает все процессы бота

echo "╔═══════════════════════════════════════════════════╗"
echo "║   Telegram RAT - Stop Bot                        ║"
echo "╚═══════════════════════════════════════════════════╝"
echo ""

echo "Stopping bot processes..."

# Kill all bot processes
pkill -9 -f bot_server.py
pkill -9 -f python

sleep 2

# Check if stopped
if pgrep -f bot_server.py > /dev/null; then
    echo "❌ Some processes still running. Trying harder..."
    ps aux | grep bot_server | grep -v grep | awk '{print $2}' | xargs kill -9 2>/dev/null
    sleep 1

    if pgrep -f bot_server.py > /dev/null; then
        echo "❌ Failed to stop bot. Manual check needed:"
        ps aux | grep bot_server
    else
        echo "✓ Bot stopped successfully"
    fi
else
    echo "✓ Bot stopped successfully"
fi

echo ""
echo "To start bot again, run:"
echo "  ./start_bot.sh           (foreground)"
echo "  ./start_bot_background.sh (background)"
