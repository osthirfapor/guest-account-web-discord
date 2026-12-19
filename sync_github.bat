
@echo off
setlocal
title GitHub Auto Sync

cd /d "%~dp0"

if not exist ".git" (
    echo ERROR: Git repository not found!
    pause
    exit /b 1
)

if not exist "%~dp0sync_github.ps1" (
    echo ERROR: sync_github.ps1 not found!
    pause
    exit /b 1
)

powershell.exe -NoLogo -NoProfile -ExecutionPolicy Bypass -File "%~dp0sync_github.ps1" %*

if errorlevel 1 (
    echo.
    echo [FAILED] GitHub upload failed.
    pause
    exit /b 1
)

echo.
echo [SUCCESS] GitHub upload completed!
pause
exit /b 0
