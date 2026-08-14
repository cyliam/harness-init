param(
    [switch]$Strict
)

$ErrorActionPreference = "Stop"

$requiredPaths = @(
    "AGENTS.md",
    "CLAUDE.md",
    "README.md",
    ".codex/skills/harness-initializer/SKILL.md",
    ".claude/skills/harness-initializer/SKILL.md",
    "init.ps1",
    "init.sh"
)

$optionalPaths = @()

Write-Host "Checking AI agent harness files..." -ForegroundColor Cyan

$missing = @()

foreach ($path in $requiredPaths) {
    if (Test-Path -LiteralPath $path) {
        Write-Host "[ok]      $path" -ForegroundColor Green
    }
    else {
        Write-Host "[missing] $path" -ForegroundColor Red
        $missing += $path
    }
}

foreach ($path in $optionalPaths) {
    if (Test-Path -LiteralPath $path) {
        Write-Host "[ok]      $path" -ForegroundColor DarkGreen
    }
    else {
        Write-Host "[optional missing] $path" -ForegroundColor Yellow
    }
}

if ($missing.Count -gt 0) {
    Write-Host ""
    Write-Host "Harness check failed:" -ForegroundColor Red
    foreach ($item in $missing) {
        Write-Host "- $item" -ForegroundColor Red
    }
    exit 1
}

if ($Strict) {
    Write-Host "[ok]      strict checks passed" -ForegroundColor Green
}

Write-Host ""
Write-Host "Harness check passed." -ForegroundColor Cyan
