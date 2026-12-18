@echo off
title VOIRA Ops Web Dashboard
cd /d "%~dp0voira-ops-—-free-fire-bot-&-automation-suite"

where node >nul 2>&1
if errorlevel 1 (
    echo [ERROR] Node.js is not installed!
    echo Please install Node.js LTS from: https://nodejs.org/
    pause
    exit /b 1
)

if not exist "node_modules" (
    echo Installing dependencies...
    call npm install
)

start "" cmd /c "timeout /t 3 /nobreak >nul & start http://127.0.0.1:3000"
call npm run dev
pause
