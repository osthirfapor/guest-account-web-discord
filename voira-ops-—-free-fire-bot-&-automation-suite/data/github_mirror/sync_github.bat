@echo off
title GitHub Auto Sync
cd /d "%~dp0"

set "GIT_EXE="
for /f "delims=" %%G in ('where git 2^>nul') do (
    set "GIT_EXE=%%G"
    goto :found_git
)
if exist "C:\Program Files\Git\cmd\git.exe" set "GIT_EXE=C:\Program Files\Git\cmd\git.exe"
if not defined GIT_EXE if exist "C:\Program Files (x86)\Git\cmd\git.exe" set "GIT_EXE=C:\Program Files (x86)\Git\cmd\git.exe"
if not defined GIT_EXE if exist "%LOCALAPPDATA%\Programs\Git\cmd\git.exe" set "GIT_EXE=%LOCALAPPDATA%\Programs\Git\cmd\git.exe"

:found_git
if not defined GIT_EXE (
    echo [ERROR] Git is not installed on this PC!
    echo Please install Git from: https://git-scm.com/download/win
    pause
    exit /b 1
)

if not exist ".git" (
    echo Initializing Git repository...
    "%GIT_EXE%" init
    "%GIT_EXE%" branch -M main
)

"%GIT_EXE%" config user.name >nul 2>&1
if errorlevel 1 (
    set /p "GIT_NAME=Enter your GitHub Name: "
    "%GIT_EXE%" config user.name "%GIT_NAME%"
)
"%GIT_EXE%" config user.email >nul 2>&1
if errorlevel 1 (
    set /p "GIT_EMAIL=Enter your GitHub Email: "
    "%GIT_EXE%" config user.email "%GIT_EMAIL%"
)

"%GIT_EXE%" remote get-url origin >nul 2>&1
if errorlevel 1 (
    set /p "REPO_URL=Paste your GitHub Repository URL (e.g. https://github.com/user/repo.git): "
    "%GIT_EXE%" remote add origin "%REPO_URL%"
)

for /f "delims=" %%B in ('"%GIT_EXE%" rev-parse --abbrev-ref HEAD 2^>nul') do set "CUR_BRANCH=%%B"
if not defined CUR_BRANCH set "CUR_BRANCH=main"
if "%CUR_BRANCH%"=="HEAD" set "CUR_BRANCH=main"

echo.
echo [1/3] Staging changes...
"%GIT_EXE%" add .

echo [2/3] Committing changes...
"%GIT_EXE%" diff --cached --quiet
if errorlevel 1 (
    "%GIT_EXE%" commit -m "Auto sync %DATE% %TIME%"
) else (
    echo No new local changes to commit.
)

echo [3/3] Pushing to GitHub (%CUR_BRANCH%)...
"%GIT_EXE%" push -u origin %CUR_BRANCH%
if errorlevel 1 (
    echo.
    echo [!] Push rejected or remote has new commits. Trying pull --rebase and push...
    "%GIT_EXE%" pull origin %CUR_BRANCH% --rebase
    "%GIT_EXE%" push -u origin %CUR_BRANCH%
)

echo.
echo [DONE] GitHub sync finished!
pause
