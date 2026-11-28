# 🔧 Решение проблемы ConnectTimeout в Termux

## Проблема
При запуске `python bot_server.py` в Termux получаешь ошибку:
```
telegram.error.TimedOut: Timed out
httpcore.ConnectTimeout
```

## 🛠️ Решения

### Решение 1: Проверь интернет-соединение

```bash
# Проверь доступ к Telegram API
ping api.telegram.org

# Проверь DNS
nslookup api.telegram.org
```

Если пинг не проходит — проблема с интернетом или файерволом.

### Решение 2: Используй VPN (если Telegram заблокирован)

Если в твоей стране Telegram заблокирован, нужен VPN:

```bash
# Установи OpenVPN или используй встроенный Android VPN
# Включи VPN, затем запусти бота
python bot_server.py
```

### Решение 3: Увеличь таймауты

Измени `bot_server.py` — увеличь таймауты для медленного соединения:

```python
# В bot_server.py найди строку:
app = Application.builder().token(BOT_TOKEN).build()

# Замени на:
from telegram.request import HTTPXRequest
request = HTTPXRequest(
    connection_pool_size=8,
    connect_timeout=60.0,      # Увеличено с 5 до 60
    read_timeout=60.0,         # Увеличено с 5 до 60
    write_timeout=60.0,        # Увеличено с 5 до 60
    pool_timeout=60.0
)
app = Application.builder().token(BOT_TOKEN).request(request).build()
```

### Решение 4: Используй прокси

Если у тебя есть HTTP/SOCKS прокси:

```python
from telegram.request import HTTPXRequest
import httpx

proxy_url = "http://your-proxy:8080"  # или socks5://...
request = HTTPXRequest(
    proxy=proxy_url,
    connect_timeout=30.0,
    read_timeout=30.0
)
app = Application.builder().token(BOT_TOKEN).request(request).build()
```

### Решение 5: Запусти через Termux:API

Если Android блокирует фоновые соединения:

```bash
# Установи Termux:API
pkg install termux-api

# Дай разрешения в настройках Android:
# Настройки → Приложения → Termux → Разрешения → Всё разрешить

# Запусти бота
python bot_server.py
```

### Решение 6: Отключи энергосбережение для Termux

Android может ограничивать фоновую сеть для экономии батареи:

1. **Настройки Android** → **Приложения** → **Termux**
2. **Батарея** → Снять оптимизацию батареи
3. **Мобильные данные** → Разрешить фоновые данные
4. **Wi-Fi** → Разрешить в режиме ожидания

### Решение 7: Используй Webhook вместо Polling

Если polling не работает, используй webhook (требует публичный URL):

```python
# Вместо:
app.run_polling()

# Используй:
app.run_webhook(
    listen="0.0.0.0",
    port=8443,
    url_path="webhook",
    webhook_url="https://ваш-домен.com/webhook"
)
```

Для получения публичного URL используй ngrok:

```bash
# Установи ngrok
pkg install wget
wget https://bin.equinox.io/c/bNyj1mQVY4c/ngrok-v3-stable-linux-arm.tgz
tar -xvzf ngrok-v3-stable-linux-arm.tgz

# Запусти ngrok
./ngrok http 8443

# Используй полученный URL в webhook_url
```

## 🔍 Диагностика

### Проверь доступность Telegram API:

```bash
# Test 1: HTTPS запрос к API
curl -v https://api.telegram.org/bot8699786611:AAFR2I2w82zju8Oy4KIfTZFb1lluehwpmyI/getMe

# Test 2: Проверь DNS
nslookup api.telegram.org

# Test 3: Проверь маршрут
traceroute api.telegram.org
```

### Проверь логи подробно:

```bash
# Запусти с debug логами
python -c "import logging; logging.basicConfig(level=logging.DEBUG)" && python bot_server.py
```

## ✅ Быстрое решение (Чаще всего помогает)

Добавь в `bot_server.py` после импортов:

```python
import logging
logging.basicConfig(level=logging.INFO)
logger = logging.getLogger(__name__)

# Добавь в main() перед app.run_polling():
from telegram.request import HTTPXRequest
request = HTTPXRequest(
    connection_pool_size=8,
    connect_timeout=60.0,
    read_timeout=60.0,
    write_timeout=60.0,
    pool_timeout=60.0
)
app = Application.builder().token(BOT_TOKEN).request(request).build()
```

## 🌐 Альтернатива: Запусти на компьютере

Если на телефоне не получается — запусти бота на компьютере:

```bash
# На Windows
cd M:\omni\telegram_rat
python bot_server.py

# Или через батник
test_bot.bat
```

Компьютер может быть сервером, а телефон — просто для управления через Telegram.

## 📱 Проверь права Termux

```bash
# Дай Termux все разрешения
termux-setup-storage

# Перезапусти Termux
exit
# (Открой Termux заново)
```

## 🔄 Если ничего не помогло

1. Используй VPN (ProtonVPN, Windscribe, OpenVPN)
2. Запусти бота на компьютере вместо телефона
3. Используй webhook с ngrok вместо polling
4. Проверь, не заблокирован ли Telegram в твоей сети

---

**Самая частая причина:** Telegram API заблокирован в твоей стране/сети или Android блокирует фоновые соединения Termux.

**Самое быстрое решение:** Включи VPN и попробуй снова.
