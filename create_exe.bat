@echo off
REM Скрипт для создания исполняемого файла PDF Extractor для Windows
REM Требуется установленный pyinstaller

echo Создание исполняемого файла PDF Extractor...
echo.

REM Проверка наличия виртуального окружения
if not exist venv\Scripts\python.exe (
    echo Виртуальное окружение не найдено. Создание виртуального окружения...
    python -m venv venv
    if errorlevel 1 (
        echo Ошибка создания виртуального окружения.
        echo Убедитесь, что Python установлен и доступен в PATH.
        pause
        exit /b 1
    )
)

echo Виртуальное окружение найдено. Проверка зависимостей...

REM Используем python из виртуального окружения
set PYTHON_PATH=venv\Scripts\python.exe

REM Проверка установки зависимостей
%PYTHON_PATH% -c "import PyPDF2, pdfplumber, tabula" 2>nul
if errorlevel 1 (
    echo Установка зависимостей...
    %PYTHON_PATH% -m pip install -r requirements.txt
)

REM Проверка установки pyinstaller
if not exist venv\Scripts\pyinstaller.exe (
    echo Установка pyinstaller...
    %PYTHON_PATH% -m pip install pyinstaller
)

echo.
echo Создание .exe файла...
echo.

REM Проверка пути к Python
echo Используемый Python: %PYTHON_PATH%
%PYTHON_PATH% --version

REM Создание .exe файла с использованием pyinstaller
echo Запуск pyinstaller...
venv\Scripts\pyinstaller.exe --onefile --name pyfrompdf --hidden-import src.cli --hidden-import src.pdf_extractor --hidden-import src.utils.logger --hidden-import src.utils.validators main.py

REM Проверка кода выхода
if errorlevel 1 (
    echo Ошибка выполнения pyinstaller.
    echo Код выхода: %errorlevel%
    pause
    exit /b 1
)

REM Проверка результата
if exist dist\pyfrompdf.exe (
    echo.
    echo Исполняемый файл создан: dist\pyfrompdf.exe
    echo.
    echo Пример использования:
    echo   .\dist\pyfrompdf.exe extract --input docs\example.pdf --output result.json
    echo.
    echo Готово! ✓
) else (
    echo.
    echo Ошибка: Исполняемый файл не создан.
    echo Проверьте логи выше на наличие ошибок.
    pause
    exit /b 1
)

echo.
pause