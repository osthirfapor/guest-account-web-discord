@echo off
title Guild Bot Website
cd /d "%~dp0guild bot\Habib-main"
set PORT=8080
start "" cmd /c "timeout /t 2 /nobreak >nul & start http://127.0.0.1:8080"
python app.py
pause
