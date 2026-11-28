#!/data/data/com.termux/files/usr/bin/bash

# Telegram RAT Bot - View Logs
# Показывает логи бота

echo "╔═══════════════════════════════════════════════════╗"
echo "║   Telegram RAT - Bot Logs                        ║"
echo "╚═══════════════════════════════════════════════════╝"
echo ""

LOG_FILE=~/telegram-rat/bot.log

if [ -f "$LOG_FILE" ]; then
    echo "Showing last 50 lines of bot.log"
    echo "Press Ctrl+C to exit"
    echo "═══════════════════════════════════════════════════"
    echo ""
    tail -f -n 50 "$LOG_FILE"
else
    echo "❌ Log file not found: $LOG_FILE"
    echo ""
    echo "Bot may not be running in background."
    echo "To start in background: ./start_bot_background.sh"
fi
