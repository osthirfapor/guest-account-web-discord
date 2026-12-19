
@echo off
setlocal EnableExtensions
title GitHub Auto Sync

cd /d "%~dp0"

echo.
echo =====================================
echo          GITHUB AUTO SYNC
echo =====================================
echo.

where git >nul 2>&1
if errorlevel 1 (
    echo [ERROR] Git is not installed or not in PATH.
    goto :failed
)

if not exist "%~dp0.git" (
    echo [ERROR] Git repository not found!
    goto :failed
)

if not exist "%~dp0sync_github.ps1" (
    echo [ERROR] sync_github.ps1 not found!
    goto :failed
)

echo [INFO] Starting upload...
echo.

powershell.exe -NoLogo -NoProfile -NonInteractive -ExecutionPolicy Bypass -File "%~dp0sync_github.ps1" %*

set "RESULT=%ERRORLEVEL%"

if not "%RESULT%"=="0" (
    echo.
    echo [FAILED] GitHub upload failed.
    echo [INFO] Exit code: %RESULT%
    goto :failed
)

echo.
echo =====================================
echo       UPLOAD SUCCESSFUL!
echo =====================================
goto :end

:failed
echo.
echo =====================================
echo             FAILED!
echo =====================================
pause
exit /b 1

:end
pause
exit /b 0
