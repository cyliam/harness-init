param(
    [switch]$Strict,
    [switch]$Full
)

$ErrorActionPreference = "Stop"

$corePaths = @(
    "AGENTS.md",
    "CLAUDE.md",
    "README.md",
    ".codex/skills/harness-initializer/SKILL.md",
    ".claude/skills/harness-initializer/SKILL.md",
    "init.ps1",
    "init.sh"
)

$fullPaths = @(
    "AGENTS.md",
    "CLAUDE.md",
    "feature_list.json",
    "progress.md",
    "session-handoff.md",
    ".codex/overview.md",
    ".codex/coding-workflows.md",
    ".codex/prompts",
    ".codex/templates",
    ".codex/checklists",
    ".codex/skills/harness-initializer/SKILL.md",
    ".codex/rules",
    ".codex/rules/standards.md",
    ".codex/rules/architecture.md",
    ".codex/rules/testing.md",
    ".codex/rules/commands.md",
    ".codex/rules/dependencies.md",
    ".codex/rules/security.md",
    ".codex/rules/data-model.md",
    ".codex/rules/api-contracts.md",
    ".codex/rules/release.md",
    ".claude/overview.md",
    ".claude/coding-workflows.md",
    ".claude/skills/harness-initializer/SKILL.md",
    ".claude/commands",
    ".claude/agents",
    ".claude/rules",
    ".claude/rules/standards.md",
    ".claude/rules/architecture.md",
    ".claude/rules/testing.md",
    ".claude/rules/commands.md",
    ".claude/rules/dependencies.md",
    ".claude/rules/security.md",
    ".claude/rules/data-model.md",
    ".claude/rules/api-contracts.md",
    ".claude/rules/release.md",
    "init.ps1",
    "init.sh"
)

$requiredPaths = if ($Full) { $fullPaths } else { $corePaths }
$mode = if ($Full) { "full target harness" } else { "core harness" }

Write-Host "Checking $mode files..." -ForegroundColor Cyan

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

if ($Full -and (Test-Path -LiteralPath "feature_list.json")) {
    try {
        Get-Content -Raw -LiteralPath "feature_list.json" | ConvertFrom-Json | Out-Null
        Write-Host "[ok]      feature_list.json is valid JSON" -ForegroundColor Green
    }
    catch {
        Write-Host "[invalid] feature_list.json is not valid JSON" -ForegroundColor Red
        $missing += "feature_list.json: invalid JSON"
    }
}

if ($missing.Count -gt 0) {
    Write-Host ""
    Write-Host "Harness check failed:" -ForegroundColor Red
    foreach ($item in $missing) {
        Write-Host "- $item" -ForegroundColor Red
    }
    Write-Host ""
    Write-Host "This script only checks required files; it does not generate missing harness files." -ForegroundColor Yellow
    Write-Host "To create missing files, ask the agent to use the harness-initializer skill." -ForegroundColor Yellow
    exit 1
}

if ($Strict) {
    Write-Host "[ok]      strict checks passed" -ForegroundColor Green
}

Write-Host ""
Write-Host "Harness check passed." -ForegroundColor Cyan
