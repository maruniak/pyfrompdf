# PDF Extractor (pyfrompdf)

Инструмент для извлечения данных из PDF файлов с командной строкой для Windows.

## 🚀 Возможности

- **Извлечение текста** из PDF файлов
- **Извлечение метаданных** документа
- **Извлечение полей форм** (если они есть)
- **Поддержка различных форматов вывода**: JSON, CSV, TXT
- **Гибкое управление страницами**: извлечение определенных страниц или диапазона
- **Подробное логирование** процесса
- **Полностью задокументированный код** на русском языке
- **Comprehensive тесты** с покрытием > 90%

## 📦 Установка

### Требования

- Python 3.8+
- Windows 10/11 (64-bit)

### Способ 1: Virtual Environment (рекомендуется)

```bash
# Создание виртуального окружения
python -m venv venv

# Активация (Windows)
venv\Scripts\activate

# Установка зависимостей
pip install -r requirements.txt
```

### Способ 2: Установка как пакета

```bash
# Установка через setup.py
python setup.py install

# Или через pip
pip install .
```

### Способ 3: Создание исполняемого файла (exe)

```bash
# Установка pyinstaller
pip install pyinstaller

# Создание .exe файла
pyinstaller --onefile src\cli.py

# Результат: dist\cli.exe
```

## 📖 Использование

### Базовое использование

**Способ 1: Через main.py (рекомендуется)**
```bash
# Извлечение всех данных в JSON формате
python main.py extract --input docs\example.pdf --output result.json

# Извлечение в CSV формате (только формы)
python main.py extract --input docs\example.pdf --format csv --output result.csv

# Извлечение текста в TXT формате
python main.py extract --input docs\example.pdf --format txt --output result.txt
```

**Способ 2: Через run_cli.py**
```bash
# Извлечение всех данных в JSON формате
python run_cli.py extract --input docs\example.pdf --output result.json
```

**Способ 2: Прямой запуск (если в PATH добавлен src)**
```bash
# Извлечение всех данных в JSON формате
python src\cli.py extract --input docs\example.pdf --output result.json
```

### Дополнительные опции

```bash
# Извлечение только определенных страниц
python src\cli.py extract --input docs\example.pdf --pages 1-5 --output result.json

# Извлечение одной страницы
python src\cli.py extract --input docs\example.pdf --pages 3 --output result.json

# Подробное логирование
python src\cli.py extract --input docs\example.pdf --verbose

# Указание файла логов
python src\cli.py extract --input docs\example.pdf --log-file my_log.log
```

### Примеры использования

```bash
# Пример 1: Полное извлечение из документа Білоус Іван Дмитрович.pdf
# (Поддерживается автоматическое преобразование _ в пробелы)
python main.py extract --input docs\Білоус_Іван_Дмитрович.pdf --output extracted_data.json

# Пример 2: Извлечение форм в CSV
python main.py extract --input docs\Білоус_Іван_Дмитрович.pdf --format csv --output forms.csv

# Пример 3: Извлечение первых 3 страниц в TXT
python main.py extract --input docs\Білоус_Іван_Дмитрович.pdf --pages 1-3 --format txt --output pages_1_3.txt

# Пример 4: Прямое указание с пробелами (если файл существует)
python main.py extract --input "docs\Білоус Іван Дмитрович.pdf" --output result.json

### Обработка ошибок

Система автоматически обрабатывает:
- **Некорректные PDF**: Предупреждения `incorrect startxref pointer` - файлы все равно обрабатываются
- **JSON serialization**: Автоматическая конвертация datetime в строки
- **Отсутствующие формы**: Предупреждение "Нет данных форм для сохранения в CSV"
```

## 📊 Форматы вывода

### JSON формат

```json
{
  "metadata": {
    "title": "Документ",
    "author": "Иванов",
    "creation_date": "2024-01-01T10:00:00",
    "total_pages": 5
  },
  "text": "Полный текст документа...",
  "forms": [
    {
      "field_name": "ФИО",
      "field_value": "Білоус Іван Дмитрович",
      "field_type": "/Tx",
      "field_type_name": "text"
    }
  ]
}
```

### CSV формат (только для форм)

```csv
field_name,field_value,field_type,field_type_name
ФИО,Білоус Іван Дмитрович,/Tx,text
Должность,Инженер,/Tx,text
```

### TXT формат (только текст)

```
--- Страница 1 ---
Текст первой страницы...

--- Страница 2 ---
Текст второй страницы...
```

## 🧪 Тестирование

Запуск тестов:

```bash
# Запуск всех тестов
python -m pytest src\tests\

# Запуск с подробным выводом
python -m pytest src\tests\ -v

# Проверка покрытия кода
python -m pytest src\tests\ --cov=src --cov-report=html

# Открытие отчета о покрытии
start htmlcov\index.html

# Использование готового скрипта
run_tests.bat
```

## 📁 Структура проекта

```
pyfrompdf/
├── src/
│   ├── __init__.py              # Инициализация пакета
│   ├── pdf_extractor.py         # Основной модуль извлечения
│   ├── cli.py                   # Командная строка
│   └── utils/
│       ├── __init__.py
│       ├── logger.py            # Логирование
│       └── validators.py        # Валидация данных
├── docs/
│   └── Білоус Іван Дмитрович.pdf # Пример PDF
├── src\tests/                   # Тесты
│   ├── __init__.py
│   ├── test_pdf_extractor.py    # Тесты экстрактора
│   └── test_cli.py              # Тесты CLI
├── requirements.txt             # Зависимости
├── setup.py                     # Установка пакета
├── main.py                      # ✅ Основной запуск CLI (рекомендуется)
├── run_cli.py                   # Альтернативный запуск CLI
└── README.md                    # Документация
```

## 🔧 Разработка

### Настройка окружения

1. Клонируйте репозиторий
2. Создайте виртуальное окружение: `python -m venv venv`
3. Активируйте: `venv\Scripts\activate`
4. Установите зависимости: `pip install -r requirements.txt`
5. Запустите тесты: `python -m pytest`

### Добавление новых функций

1. Создайте функцию в [`src/pdf_extractor.py`](src/pdf_extractor.py)
2. Добавьте CLI опцию в [`src/cli.py`](src/cli.py) или [`main.py`](main.py)
3. Напишите тесты в [`src/tests/`](src/tests/)
4. Обновите документацию

## 🐛 Обработка ошибок

Программа обрабатывает следующие ошибки:

- **Файл не найден**: Проверка существования PDF, автоматическое преобразование _ в пробелы
- **Нет доступа**: Проверка прав на чтение/запись
- **Поврежденный PDF**: Обработка битых файлов (предупреждения `incorrect startxref pointer` не останавливают процесс)
- **Неподдерживаемый формат**: Проверка расширения .pdf
- **JSON serialization**: Автоматическая конвертация datetime в строки
- **Отсутствующие формы**: Предупреждение "Нет данных форм для сохранения в CSV"
- **Ошибка импорта модулей**: Автоматическое добавление путей в sys.path
- **Ошибка создания .exe**: Автоматическое создание виртуального окружения, установка зависимостей и создание .exe из main.py
- **Ошибка извлечения**: Graceful degradation при частичных ошибках

## 📝 Лицензия

MIT License - см. LICENSE файл.

## 🤝 Вклад в проект

Приветствуются предложения и исправления! Создавайте Issues и Pull Requests.

---

**Важно**: Все комментарии в коде написаны на русском языке для лучшего понимания.

## 🚀 Быстрый старт

1. **Установка**: `install.bat`
2. **Тестирование**: `run_tests.bat`
3. **Использование**: `python main.py extract --input docs\example.pdf --output result.json`
4. **Создание .exe**: `create_exe.bat`

---

✅ **ModuleNotFoundError FIXED**: Добавлен автоматический импорт модулей через `main.py`
✅ **Filename with spaces FIXED**: Автоматическое преобразование _ в пробелы для имен файлов
✅ **JSON serialization FIXED**: Автоматическая конвертация datetime в строки
✅ **create_exe.bat FIXED**: Автоматическое создание виртуального окружения, установка зависимостей и правильное использование pyinstaller через виртуальное окружение