@echo off
REM Скрипт для запуска тестов PDF Extractor
REM Windows batch файл для удобного тестирования

echo Запуск тестов PDF Extractor...
echo.

REM Проверка наличия виртуального окружения
if not exist venv\Scripts\activate.bat (
    echo Ошибка: Виртуальное окружение не найдено.
    echo Создайте виртуальное окружение:
    echo   python -m venv venv
    echo   venv\Scripts\activate
    echo   pip install -r requirements.txt
    pause
    exit /b 1
)

REM Активация виртуального окружения
call venv\Scripts\activate.bat

REM Проверка установки pytest
python -c "import pytest" 2>nul
if errorlevel 1 (
    echo Установка pytest...
    pip install pytest coverage
)

echo.
echo Запуск тестов...
echo.

REM Запуск тестов с подробным выводом
python -m pytest src\tests\ -v --tb=short

REM Проверка результата
if errorlevel 1 (
    echo.
    echo Тесты завершились с ошибками!
    pause
    exit /b 1
) else (
    echo.
    echo Все тесты прошли успешно! ✓
)

echo.
echo Запуск проверки покрытия кода...
echo.

REM Запуск с проверкой покрытия
python -m pytest src\tests\ --cov=src --cov-report=term-missing --cov-report=html

echo.
echo Отчет о покрытии кода создан в папке htmlcov\
echo Для просмотра: start htmlcov\index.html

echo.
echo Готово!
pause