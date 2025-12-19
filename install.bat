@echo off
REM Скрипт установки PDF Extractor
REM Создает виртуальное окружение и устанавливает зависимости

echo Установка PDF Extractor...
echo.

REM Проверка Python
python --version >nul 2>&1
if errorlevel 1 (
    echo Ошибка: Python не найден в PATH.
    echo Установите Python 3.8+ и добавьте в PATH.
    pause
    exit /b 1
)

echo Python найден. Версия:
python --version
echo.

REM Создание виртуального окружения
echo Создание виртуального окружения...
python -m venv venv
if errorlevel 1 (
    echo Ошибка создания виртуального окружения.
    pause
    exit /b 1
)

echo.
echo Активация виртуального окружения...
call venv\Scripts\activate.bat

echo.
echo Установка зависимостей из requirements.txt...
pip install -r requirements.txt
if errorlevel 1 (
    echo Ошибка установки зависимостей.
    pause
    exit /b 1
)

echo.
echo Установка завершена! ✓
echo.
echo Для использования:
echo   1. Активируйте виртуальное окружение: venv\Scripts\activate
echo   2. Запустите: python src\cli.py --help
echo.
echo Или используйте готовые скрипты:
echo   - run_tests.bat - Запуск тестов
echo   - create_exe.bat - Создание .exe файла
echo.

echo Готово!
pause