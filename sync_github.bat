
@echo off
setlocal

cd /d "%~dp0"

if not exist "%~dp0sync_github.ps1" (
    echo ERROR: sync_github.ps1 not found!
    pause
    exit /b 1
)

powershell.exe -NoLogo -NoProfile -ExecutionPolicy Bypass -File "%~dp0sync_github.ps1" %*

if errorlevel 1 (
    echo.
    echo Upload FAILED!
    pause
    exit /b 1
)

echo.
echo Upload completed successfully!
pause
exit /b 0
