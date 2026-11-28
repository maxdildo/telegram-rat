# 🐬 Telegram RAT - Remote Administration Tool

Telegram-based Remote Administration Tool для удалённого управления компьютерами через Telegram бота.

## ✨ Функции

### 📱 Основные возможности
- ✉️ **Message** - Отправка всплывающих сообщений
- 📸 **Screenshot** - Создание скриншотов экрана
- 📷 **Webcam** - Захват изображений с веб-камеры
- ℹ️ **System Info** - Информация о системе (OS, CPU, RAM, IP)
- 📋 **Processes** - Список запущенных процессов
- ⬆️ **Upload** - Загрузка файлов на целевой компьютер
- ⬇️ **Send File** - Отправка файлов с целевого компьютера

### 🎵 DJ Effects (Управление звуком)
- 🔴 **DISABLE ALL** - Мгновенное отключение звука (мут + 0% громкости)
- 🟢 **ENABLE ALL** - Мгновенное включение звука (unmute + 50% громкости)
- 🔊 **Volume Up/Down** - Увеличение/уменьшение громкости
- 🔇 **Mute/Unmute** - Включение/выключение звука
- 🎵 **Play Sound** - Воспроизведение звуков (Beep, Alert, Horn, Error, System)
- 🎚️ **Set Volume** - Установка конкретного уровня громкости (0-100%)
- 🎹 **Text to Speech** - Озвучивание текста

### ▶️ File Runner
- Список всех загруженных файлов
- Запуск любого файла одним кликом
- Управление загруженными программами

## 📦 Установка

### Требования
- Python 3.8+
- Telegram Bot Token (от @BotFather)
- Telegram Chat ID (от @userinfobot)

### Быстрая установка

```bash
# Клонируй репозиторий
git clone https://github.com/maxdildo/telegram-rat.git
cd telegram-rat

# Установи зависимости
pip install -r requirements.txt

# Настрой config.json
nano config.json
```

### Настройка config.json

```json
{
  "bot_token": "ВАШ_BOT_TOKEN",
  "chat_id": "ВАШ_CHAT_ID",
  "allowed_user_ids": [ВАШ_USER_ID],
  "server_url": "http://localhost:5000"
}
```

## 🚀 Запуск

### Windows
```bash
# Запуск сервера
python bot_server.py

# Запуск клиента
python client.py

# Или используй скомпилированный Dolphin.exe
```

### Linux/Termux
```bash
# Запуск сервера
python bot_server.py

# Запуск в фоне
nohup python bot_server.py > bot.log 2>&1 &
```

## 📱 Запуск на Android (Termux)

Полная инструкция: [TERMUX_SETUP.md](TERMUX_SETUP.md)

Быстрый старт:
```bash
pkg update -y && pkg upgrade -y
pkg install -y git python python-pip
git clone https://github.com/maxdildo/telegram-rat.git
cd telegram-rat
pip install -r requirements.txt
python bot_server.py
```

## 🔨 Компиляция клиента

Создание Dolphin.exe:
```bash
# Установи PyInstaller
pip install pyinstaller

# Компилируй
pyinstaller --onefile --noconsole --icon=NONE --name=Dolphin --add-data "config.json;." client.py

# Файл будет в dist/Dolphin.exe
```

Или используй батник:
```bash
test_bot.bat
# Выбери опцию 6 - Rebuild Dolphin.exe
```

## 🧪 Тестирование

Используй `test_bot.bat` для быстрого тестирования:
1. Start Bot Server
2. Start Client (Dolphin.exe)
3. Test DJ Effects
4. Test File Runner
5. Install DJ Dependencies
6. Rebuild Dolphin.exe
7. Kill All Processes

## 📚 Структура проекта

```
telegram-rat/
├── bot_server.py       # Telegram бот сервер
├── client.py           # Клиент для целевого ПК
├── config.json         # Конфигурация
├── requirements.txt    # Python зависимости
├── test_bot.bat        # Тестовый батник
├── TERMUX_SETUP.md     # Инструкция для Termux
└── dist/
    └── Dolphin.exe     # Скомпилированный клиент
```

## ⚙️ Зависимости

### Основные
- `python-telegram-bot` - Telegram Bot API
- `psutil` - Информация о системе
- `Pillow` - Работа с изображениями
- `mss` - Скриншоты
- `pyautogui` - Автоматизация
- `flask` - Web сервер
- `requests` - HTTP запросы

### DJ Effects (Windows only)
- `pycaw` - Управление громкостью
- `comtypes` - COM интерфейсы
- `pyttsx3` - Text-to-Speech

## 🔒 Безопасность

⚠️ **ВАЖНО:** Это учебный проект для демонстрации возможностей Remote Administration.

- Используй только на своих устройствах или с разрешением владельца
- Храни `config.json` в безопасности (содержит bot_token)
- Используй `allowed_user_ids` для ограничения доступа
- Не используй для незаконных целей

## 🛠️ Решение проблем

### Ошибка: Module not found
```bash
pip install -r requirements.txt --upgrade
```

### DJ Effects не работают
```bash
# Только для Windows
pip install pycaw comtypes pyttsx3
```

### Port 5000 already in use
```bash
# Windows
taskkill /F /IM python.exe

# Linux
pkill -f bot_server.py
```

## 📝 TODO
- [ ] Добавить шифрование команд
- [ ] Keylogger функционал
- [ ] Удалённое управление мышью/клавиатурой
- [ ] Встроенный файловый менеджер
- [ ] Multi-device управление (несколько устройств одновременно)

## 🤝 Вклад

Pull requests приветствуются! Для крупных изменений сначала откройте issue.

## 📄 Лицензия

Этот проект предназначен только для образовательных целей. Используйте на свой риск.

## 📧 Контакты

- GitHub: [@maxdildo](https://github.com/maxdildo)
- Repository: [telegram-rat](https://github.com/maxdildo/telegram-rat)

---

**⚠️ Disclaimer:** Автор не несёт ответственности за неправомерное использование данного ПО. Используйте только в законных целях и с согласия владельца устройства.
