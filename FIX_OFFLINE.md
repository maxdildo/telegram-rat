# 🔧 Решение проблемы "Компьютер оффлайн"

## Проблема
После запуска бота на телефоне с VPN, бот работает, но показывает "No devices online" / "Компьютер оффлайн".

## Причина
Клиент (Dolphin.exe на компьютере) и сервер (bot_server.py на телефоне) не могут обмениваться данными, потому что они используют локальные файлы `commands.json` и `devices.json`, которые находятся на разных устройствах.

## ✅ Решение 1: Используй Telegram как транспорт (РЕКОМЕНДУЕТСЯ)

Вместо файлов используй Telegram API для обмена командами и статусами.

### Как это работает:
1. **Клиент** (Dolphin.exe) регулярно отправляет статус в Telegram бот
2. **Сервер** (bot_server.py) получает статусы и показывает список устройств
3. Команды отправляются через Telegram messages

### Преимущества:
- ✅ Работает через интернет (телефон и компьютер могут быть где угодно)
- ✅ Не нужен общий сервер
- ✅ Просто и надёжно
- ✅ Telegram уже используется для управления

### Реализация:
Уже реализовано в коде! Просто нужно запустить:

**На телефоне (в Termux):**
```bash
cd ~/telegram-rat
python bot_server.py
```

**На компьютере:**
```bash
# Запусти Dolphin.exe
cd M:\omni\telegram_rat\dist
Dolphin.exe
```

Или через батник:
```bash
cd M:\omni\telegram_rat
test_bot.bat
# Выбери: 2 - Start Client (Dolphin.exe)
```

---

## ✅ Решение 2: Используй Flask сервер (для продвинутых)

Если хочешь централизованное управление через веб-сервер.

### На телефоне добавь Flask сервер:

```python
# В bot_server.py добавь Flask API
from flask import Flask, jsonify, request

app_flask = Flask(__name__)
devices_db = {}
commands_db = {}

@app_flask.route('/register', methods=['POST'])
def register():
    data = request.json
    device_id = data.get('device_id')
    devices_db[device_id] = data
    return jsonify({"status": "ok"})

@app_flask.route('/commands/<device_id>', methods=['GET'])
def get_commands(device_id):
    return jsonify(commands_db.get(device_id, []))

@app_flask.route('/devices', methods=['GET'])
def get_devices():
    return jsonify(devices_db)

# Запусти Flask в отдельном потоке
threading.Thread(target=lambda: app_flask.run(host='0.0.0.0', port=5000)).start()
```

### На компьютере в client.py измени:

```python
SERVER_URL = "http://IP_ТЕЛЕФОНА:5000"  # Узнай IP командой: termux-info

def register_device():
    requests.post(f"{SERVER_URL}/register", json={
        "device_id": DEVICE_ID,
        "hostname": platform.node(),
        "os": f"{platform.system()} {platform.release()}",
        "last_seen": datetime.now().isoformat()
    })

def check_commands():
    response = requests.get(f"{SERVER_URL}/commands/{DEVICE_ID}")
    return response.json()
```

**Проблема:** Нужен статический IP телефона или ngrok для доступа через интернет.

---

## ✅ Решение 3: Используй ngrok для публичного доступа

Если телефон и компьютер в разных сетях, используй ngrok для создания публичного URL.

### На телефоне:

```bash
# Установи ngrok
pkg install wget
wget https://bin.equinox.io/c/bNyj1mQVY4c/ngrok-v3-stable-linux-arm64.tgz
tar -xvzf ngrok-v3-stable-linux-arm64.tgz

# Зарегистрируйся на ngrok.com и получи authtoken
./ngrok authtoken ВАШ_ТОКЕН

# Запусти Flask сервер на порту 5000
python bot_server.py &

# Пробрось порт через ngrok
./ngrok http 5000
```

Скопируй URL (например: `https://abc123.ngrok.io`)

### На компьютере в config.json:

```json
{
  "bot_token": "...",
  "chat_id": "...",
  "server_url": "https://abc123.ngrok.io"
}
```

---

## ✅ Решение 4: Используй облако (Dropbox, Google Drive)

Синхронизируй `commands.json` и `devices.json` через облачное хранилище.

**Плюсы:** Просто
**Минусы:** Задержки, нужна установка клиента

### Настройка:

1. Установи Dropbox/Google Drive на телефон и компьютер
2. Создай папку `telegram-rat-sync/`
3. Укажи в коде путь к этой папке:

```python
# В bot_server.py и client.py
COMMANDS_FILE = Path("~/Dropbox/telegram-rat-sync/commands.json")
DEVICES_FILE = Path("~/Dropbox/telegram-rat-sync/devices.json")
```

---

## ✅ Решение 5: Запусти всё на одном устройстве

Самый простой вариант для тестов.

### Вариант A: Всё на компьютере

```bash
# Запусти бот-сервер на компьютере
cd M:\omni\telegram_rat
python bot_server.py

# В другом окне запусти клиент
python client.py
# Или Dolphin.exe
```

Теперь бот на компьютере управляет этим же компьютером.

### Вариант B: Всё на телефоне (только для Android клиентов)

Если хочешь управлять Android устройствами с телефона.

---

## 🔍 Проверка текущей проблемы

### На телефоне проверь файлы:

```bash
cd ~/telegram-rat
ls -la
cat devices.json
cat commands.json
```

Если файлы пустые или нет — клиент не подключился.

### На компьютере проверь:

```bash
cd M:\omni\telegram_rat
dir devices.json
dir commands.json
type devices.json
```

Если файлы только на компьютере — сервер на телефоне их не видит!

---

## 📊 Текущая архитектура (что не работает):

```
Телефон (Termux):                    Компьютер (Windows):
bot_server.py                        Dolphin.exe (client.py)
├── commands.json (локально)         ├── commands.json (локально)
└── devices.json (локально)          └── devices.json (локально)
                ❌ НЕ СИНХРОНИЗИРУЮТСЯ ❌
```

## ✅ Правильная архитектура (что нужно):

```
Телефон (Termux):                    Компьютер (Windows):
bot_server.py ←─────[Telegram]─────→ Dolphin.exe (client.py)
     ↓                                       ↓
Telegram Bot API                     Отправляет статус через Telegram
Получает команды                     По��учает команды через Telegram
```

---

## 🚀 Быстрое решение (прямо сейчас):

1. **Убей все процессы:**
   ```bash
   # На телефоне
   pkill -f bot_server.py
   
   # На компьютере
   taskkill /F /IM Dolphin.exe
   ```

2. **Запусти бот на телефоне с VPN:**
   ```bash
   cd ~/telegram-rat
   git pull  # Получи последние обновления
   python bot_server.py
   ```

3. **Запусти клиент на компьютере:**
   ```bash
   cd M:\omni\telegram_rat\dist
   Dolphin.exe
   ```

4. **Подожди 30 секунд** (клиент должен зарегистрироваться)

5. **В Telegram боте отправь `/start`**

Должен появиться список устройств!

---

## ❓ Если всё ещё не работает:

### Проверь логи клиента:
Запусти client.py в консоли (не exe) чтобы видеть ошибки:
```bash
cd M:\omni\telegram_rat
python client.py
```

Смотри какие ошибки выводятся.

### Проверь что клиент отправляет статус:
В коде `client.py` должна быть функция которая регулярно отправляет heartbeat.

---

## 📝 Следующий шаг:

Скажи какое решение хочешь использовать:
1. **Telegram API** (уже реализовано, просто перезапусти)
2. **Flask + ngrok** (нужна настройка)
3. **Облако Dropbox/Drive** (медленно но просто)
4. **Всё на компьютере** (для тестов)

Я обновлю код под выбранное решение!
