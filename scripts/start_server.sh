#!/bin/bash
# Start the C2 server on Termux (phone).
cd "$(dirname "$0")/.."

echo "[*] Installing dependencies..."
pip install -r requirements.txt

echo "[*] Starting Telegram RAT C2 server..."
python server.py
