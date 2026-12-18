@echo off
title Guild Bot Website
set "ROOT_DIR=%~dp0"
cd /d "%ROOT_DIR%guild bot\Habib-main"
set PORT=8080

set "PY_EXE=%ROOT_DIR%.venv\Scripts\python.exe"
if not exist "%PY_EXE%" set "PY_EXE=C:\Users\Admin\AppData\Local\Python\bin\python.exe"
if not exist "%PY_EXE%" (
    for /f "delims=" %%P in ('where python 2^>nul') do (
        set "PY_EXE=%%P"
        goto :found_py
    )
)
:found_py
if not exist "%PY_EXE%" (
    echo [ERROR] Python executable not found!
    pause
    exit /b 1
)

echo Using Python: %PY_EXE%
echo Starting Guild Bot Website on http://127.0.0.1:%PORT% ...
start "" cmd /c "timeout /t 3 /nobreak >nul & start http://127.0.0.1:%PORT%"
"%PY_EXE%" app.py
pause
