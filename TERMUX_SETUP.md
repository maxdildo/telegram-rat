# 📱 Запуск Telegram RAT бота на телефоне через Termux

## 🔧 Шаг 1: Установка Termux

1. Скачай **Termux** с F-Droid (не из Google Play!)
   - Ссылка: https://f-droid.org/en/packages/com.termux/
   - Или используй APK: https://github.com/termux/termux-app/releases

## 📦 Шаг 2: Настройка Termux

Открой Termux и выполни команды:

```bash
# Обновление пакетов
pkg update -y && pkg upgrade -y

# Установка необходимых пакетов
pkg install -y git python python-pip

# Установка дополнительных зависимостей
pkg install -y libjpeg-turbo libpng

# Предоставление доступа к хранилищу (опционально)
termux-setup-storage
```

## 🚀 Шаг 3: Клонирование репозитория

Если ты ещё не залил код на GitHub:

### Вариант A: Через GitHub

На компьютере (в папке M:\omni\telegram_rat):

```bash
# Создай репозиторий на GitHub (например: username/telegram-rat)
# Затем:

git init
git add bot_server.py config.json requirements.txt
git commit -m "Initial commit"
git branch -M main
git remote add origin https://github.com/ТВОЙ_USERNAME/telegram-rat.git
git push -u origin main
```

Потом в Termux на телефоне:

```bash
# Клонируй репозиторий
git clone https://github.com/ТВОЙ_USERNAME/telegram-rat.git

# Перейди в папку
cd telegram-rat
```

### Вариант B: Без GitHub (прямая загрузка)

На телефоне в Termux:

```bash
# Создай папку
mkdir telegram-rat
cd telegram-rat

# Скачай файлы напрямую (если у тебя есть прямые ссылки)
# Или используй curl/wget для загрузки файлов
```

## 📝 Шаг 4: Создание файлов вручную (если нет Git)

Если не хочешь использовать Git, создай файлы вручную:

```bash
# Создай папку
mkdir telegram-rat
cd telegram-rat

# Создай config.json
cat > config.json << 'EOF'
{
  "bot_token": "ТВОЙ_BOT_TOKEN",
  "chat_id": "ТВОЙ_CHAT_ID",
  "allowed_user_ids": [ТВОЙ_USER_ID],
  "server_url": "http://localhost:5000"
}
EOF

# Создай requirements.txt
cat > requirements.txt << 'EOF'
python-telegram-bot==21.10.0
pillow
psutil
pyautogui
opencv-python
requests
flask
EOF

# Создай bot_server.py
nano bot_server.py
# (скопируй содержимое bot_server.py сюда)
```

## 🔑 Шаг 5: Настройка конфигурации

Отредактируй `config.json`:

```bash
nano config.json
```

Заполни:
- `bot_token` — токен от @BotFather
- `chat_id` — твой Telegram ID (узнай у @userinfobot)
- `allowed_user_ids` — список ID пользователей (например: [123456789])

## 📦 Шаг 6: Установка зависимостей

```bash
# Установи Python библиотеки
pip install -r requirements.txt

# Если requirements.txt нет, установи вручную:
pip install python-telegram-bot pillow psutil pyautogui opencv-python requests flask
```

## ▶️ Шаг 7: Запуск бота

### Способ 1: Автоматический запуск (РЕКОМЕНДУЕТСЯ)

```bash
# Сделай скрипт исполняемым (один раз)
chmod +x start_bot.sh start_bot_background.sh stop_bot.sh view_logs.sh

# Запусти бота (foreground - видишь логи)
./start_bot.sh

# ИЛИ запусти в фоне (работает после закрытия Termux)
./start_bot_background.sh
```

### Способ 2: Ручной запуск

```bash
# Убей старые процессы
pkill -9 -f python
sleep 5

# Запусти бота
python bot_server.py
```

Если всё прошло успешно, увидишь:
```
INFO:__main__:Starting Telegram RAT Bot Server...
INFO:__main__:Loaded 0 devices from storage
INFO:__main__:Bot server started! Ready to accept commands.
```

## 🔄 Автозапуск в фоне (опционально)

### Быстрое управление ботом:

```bash
cd ~/telegram-rat

# Запуск бота в фоне
./start_bot_background.sh

# Просмотр логов
./view_logs.sh

# Остановка бота
./stop_bot.sh

# Перезапуск бота
./stop_bot.sh && sleep 5 && ./start_bot_background.sh
```

### Способ 1: Использование `screen`

```bash
# Установи screen
pkg install -y screen

# Создай сессию
screen -S telegram_bot

# Запусти бота
python bot_server.py

# Выйди из screen (не останавливая бот)
# Нажми: Ctrl+A затем D

# Вернуться к боту:
screen -r telegram_bot

# Остановить бота:
screen -r telegram_bot
# Нажми Ctrl+C, затем exit
```

### Способ 2: Использование `nohup`

```bash
# Запусти бота в фоне
nohup python bot_server.py > bot.log 2>&1 &

# Проверь процесс
ps aux | grep python

# Остановить бота
pkill -f bot_server.py
```

### Способ 3: Termux:Boot (автозапуск при включении телефона)

```bash
# Установи Termux:Boot из F-Droid
# https://f-droid.org/en/packages/com.termux.boot/

# Создай скрипт автозапуска
mkdir -p ~/.termux/boot
nano ~/.termux/boot/start_bot.sh
```

Содержимое `start_bot.sh`:

```bash
#!/data/data/com.termux/files/usr/bin/bash
cd ~/telegram-rat
python bot_server.py > ~/bot.log 2>&1 &
```

Сделай скрипт исполняемым:

```bash
chmod +x ~/.termux/boot/start_bot.sh
```

## 🌐 Доступ к боту через интернет (опционально)

Если нужен доступ извне (не localhost):

```bash
# Установи ngrok
pkg install -y wget unzip
wget https://bin.equinox.io/c/bNyj1mQVY4c/ngrok-v3-stable-linux-arm.tgz
tar -xvzf ngrok-v3-stable-linux-arm.tgz
./ngrok authtoken ВАШ_NGROK_TOKEN

# Запусти ngrok
./ngrok http 5000
```

Скопируй URL (например: `https://abc123.ngrok.io`) и обнови `server_url` в `config.json` клиентов.

## ❌ Решение проблем

### Ошибка: `ModuleNotFoundError: No module named 'telegram'`

```bash
pip install python-telegram-bot --upgrade
```

### Ошибка: `Permission denied`

```bash
chmod +x bot_server.py
python bot_server.py
```

### Ошибка: `Address already in use`

```bash
# Убей процесс на порту 5000
pkill -f bot_server.py
# Или найди и убей вручную:
ps aux | grep python
kill -9 PID
```

### Ошибка: `No module named 'PIL'`

```bash
pip install pillow
```

## 📋 Быстрая шпаргалка команд

```bash
# Запуск бота
cd ~/telegram-rat && python bot_server.py

# Запуск в фоне
cd ~/telegram-rat && nohup python bot_server.py > bot.log 2>&1 &

# Остановка бота
pkill -f bot_server.py

# Просмотр логов
tail -f ~/telegram-rat/bot.log

# Обновление кода из Git
cd ~/telegram-rat && git pull

# Перезапуск бота
pkill -f bot_server.py && python bot_server.py &
```

## ✅ Проверка работы

1. Запусти бота: `python bot_server.py`
2. Открой Telegram
3. Найди своего бота (@твой_бот)
4. Отправь команду: `/start`
5. Должен появиться список устройств

## 🎉 Готово!

Теперь бот работает на телефоне 24/7 (если телефон включён и Termux запущен).

**Важно:**
- Не закрывай Termux полностью (используй screen/nohup)
- Держи телефон на зарядке для 24/7 работы
- Включи "Не выгружать из памяти" для Termux в настройках Android

---

## 🔄 Обновление бота

Когда обновишь код на компьютере:

```bash
# На компьютере (если используешь Git)
git add .
git commit -m "Updated bot"
git push

# На телефоне в Termux
cd ~/telegram-rat
git pull
pkill -f bot_server.py
python bot_server.py &
```

---

**Нужна помощь?** Проверь логи: `tail -f bot.log`
