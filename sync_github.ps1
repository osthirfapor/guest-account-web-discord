
$ErrorActionPreference = "Stop"

try {
    Write-Host "`n===== GITHUB AUTO SYNC =====" -ForegroundColor Cyan

    $root = $PSScriptRoot
    Set-Location $root

    # Check Git
    git --version
    if ($LASTEXITCODE -ne 0) {
        throw "Git is not installed."
    }

    # Sensitive files to exclude
    $ignore = @(
        ".env",
        ".env.*",
        "*.token",
        "*discord_config*.json",
        "*bot_token*.json",
        "*secret*.json",
        "*credentials*.json"
    )

    $gitignore = Join-Path $root ".gitignore"

    if (!(Test-Path $gitignore)) {
        New-Item -Path $gitignore -ItemType File | Out-Null
    }

    $existing = Get-Content $gitignore -ErrorAction SilentlyContinue

    foreach ($item in $ignore) {
        if ($existing -notcontains $item) {
            Add-Content -Path $gitignore -Value $item
        }
    }

    # Stage changes
    git add -A
    if ($LASTEXITCODE -ne 0) {
        throw "Git add failed."
    }

    # Check staged changes for obvious token patterns
    $staged = git diff --cached --name-only

    foreach ($file in $staged) {
        if ($file -match '\.env|discord_config|bot_token|secret|credentials') {
            throw "Potential sensitive file staged: $file"
        }
    }

    # Commit
    git diff --cached --quiet

    if ($LASTEXITCODE -eq 1) {
        git commit -m "Update project"

        if ($LASTEXITCODE -ne 0) {
            throw "Git commit failed."
        }
    }
    elseif ($LASTEXITCODE -ne 0) {
        throw "Unable to check staged changes."
    }
    else {
        Write-Host "No new changes to commit." -ForegroundColor Yellow
    }

    # Push
    git push origin main

    if ($LASTEXITCODE -ne 0) {
        throw "GitHub rejected the push. Check the secret scanning message."
    }

    Write-Host "`nUPLOAD SUCCESSFUL!" -ForegroundColor Green
}
catch {
    Write-Host "`nERROR: $($_.Exception.Message)" -ForegroundColor Red
    exit 1
}
