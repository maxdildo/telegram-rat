# Telegram RAT — Refactored for Termux Hosting

Remote administration tool rebuilt so the **bot server runs on a phone via Termux** and
controls Windows clients over an encrypted HTTP command channel. Results are forwarded
back to the operator through Telegram.

> This is dual-use security engineering. Operate only on devices you own or have
> explicit written permission to administer.

## Architecture

| Component | Runs on | Role |
|-----------|---------|------|
| `server.py` | Termux (phone) | Telegram bot control panel + HTTP API for clients |
| `client/agent.py` | Windows (target) | Registers, polls for commands, executes, sends results |
| `core/storage.py` | both | JSON device + command queue persistence |
| `core/crypto.py` | both | AES-256-GCM command/result encryption |

### Communication flow

1. Client registers with `POST /register` on the phone.
2. Client polls `GET /poll` every N seconds. The server returns encrypted command blobs.
3. Client decrypts, executes, and posts results to `POST /result`.
4. Screenshots / webcam / exfiltrated files are uploaded via `POST /file`.
5. The server forwards results (text, photo, document) to the operator's Telegram chat.

The operator uses Telegram inline buttons (`/start`) to queue commands. No Telegram
`getUpdates` conflict between server and clients, because only the server polls Telegram;
clients use plain HTTP.

## Directory layout

```
telegram-rat/
├── config.json          # secrets & settings (commit this, no .gitignore hiding)
├── requirements.txt     # Python dependencies
├── README.md
├── core/
│   ├── __init__.py
│   ├── storage.py       # JSON devices + command queue
│   ├── protocol.py      # command identifiers
│   └── crypto.py        # AES-256-GCM encryption
├── server.py            # C2 server (Termux): Telegram bot + Flask HTTP API
├── client/
│   ├── __init__.py
│   ├── agent.py         # Windows client: register, poll, execute, report
│   ├── commands.py      # command implementations
│   ├── hide.py          # hide console window
│   └── persistence.py   # HKCU Run autostart
├── scripts/
│   ├── start_server.sh  # Termux launcher
│   ├── start_client.bat # Windows launcher
│   └── install_autostart.bat
├── build/
│   ├── Dolphin.spec     # PyInstaller spec
│   └── build_client.bat # compiles dist/Dolphin.exe
├── data/                # created at runtime: devices, commands, uploads
├── temp_screenshots/    # created at runtime
└── dist/                # compiled client output
```

## Setup

### 1. Configure

Edit `config.json` (or set environment variables):

```json
{
  "bot_token": "YOUR_BOT_TOKEN",
  "admin_user_id": 123456789,
  "admin_chat_id": 123456789,
  "client_token": "STRONG_RANDOM_STRING",
  "command_key": "",
  "server_url": "http://<phone-ip>:8080",
  "http_port": 8080,
  "poll_interval": 5,
  "heartbeat_interval": 60,
  "device_id": ""
}
```

- `bot_token` — from @BotFather.
- `admin_user_id` / `admin_chat_id` — your Telegram user/chat ID.
- `client_token` — shared secret between clients and the server HTTP API.
- `command_key` — leave blank; the server auto-generates an AES-256 key on first run
  and writes it back to `config.json`. Sync that updated file to your clients (via
  Git/GitHub) so they can decrypt commands.
- `server_url` — URL the client uses to reach the phone (same Wi-Fi, or port-forwarded).

### 2. Run the server on Termux

```bash
pkg update && pkg upgrade       # sync the package database
pkg install python git          # install Python + Git
# Try the system package (pre-built, fastest):
#   If it succeeds, cv2 will be available import cv2
#   If you get "unable to locate package", skip to the pip step below.
# pkg install python-opencv
# If the system package fails, use pip (headless wheel compiles in ~30s):
pip install -r requirements.txt
chmod +x scripts/start_server.sh
./scripts/start_server.sh
```

The server starts Flask on port `8080` and the Telegram bot in the same process.

> **Network:** The Windows client must reach `server_url`. If the phone and client are on
> different networks, forward port 8080 or use a reverse tunnel (e.g. ngrok / ssh -R).

### 3. Build and run the client (Windows)

```bash
cd build
build_client.bat
```

This produces `dist/Dolphin.exe` (single file, no console window).

```bash
scripts/install_autostart.bat   # optional persistence
dist\Dolphin.exe                # run manually for testing
```

The client reads `config.json` next to the executable, registers with the phone,
and begins polling for commands.

## Operator usage

1. Start `server.py` on the phone.
2. Message your bot on Telegram and send `/start`.
3. Select a device from the inline keyboard.
4. Choose an action: Screenshot, Webcam, SysInfo, Processes, Message, Send File,
   Upload File, Run File, DJ Effects.
5. Results appear in your Telegram chat.

## Security notes

- All commands and results are encrypted with AES-256-GCM using `command_key`.
- Client-to-server authentication uses `client_token` (Bearer header).
- Operator access to the Telegram bot is restricted to `admin_user_id`.
- `config.json` contains secrets. It is intentionally **not** hidden in `.gitignore`
  because you transfer the project via Git/GitHub. Treat the repository as private
  and rotate tokens if it is ever exposed.

## Building

```bash
cd build
build_client.bat
```

Output: `dist/Dolphin.exe`.

## Old files

`bot_server.py`, `client.py`, and `bot_unified.py` from the previous layout are
superseded by `server.py` and `client/agent.py`. They can be removed.
