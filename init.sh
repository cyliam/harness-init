#!/usr/bin/env bash
set -euo pipefail

strict=false
full=false

for arg in "$@"; do
  case "$arg" in
    --strict|-Strict) strict=true ;;
    --full|-Full) full=true ;;
  esac
done

core_paths=(
  "AGENTS.md"
  "CLAUDE.md"
  "README.md"
  ".codex/skills/harness-initializer/SKILL.md"
  ".claude/skills/harness-initializer/SKILL.md"
  "init.ps1"
  "init.sh"
)

full_paths=(
  "AGENTS.md"
  "CLAUDE.md"
  "feature_list.json"
  "progress.md"
  "session-handoff.md"
  ".codex/overview.md"
  ".codex/coding-workflows.md"
  ".codex/prompts"
  ".codex/templates"
  ".codex/checklists"
  ".codex/skills/harness-initializer/SKILL.md"
  ".codex/rules"
  ".codex/rules/standards.md"
  ".codex/rules/architecture.md"
  ".codex/rules/testing.md"
  ".codex/rules/commands.md"
  ".codex/rules/dependencies.md"
  ".codex/rules/security.md"
  ".codex/rules/data-model.md"
  ".codex/rules/api-contracts.md"
  ".codex/rules/release.md"
  ".claude/overview.md"
  ".claude/coding-workflows.md"
  ".claude/skills/harness-initializer/SKILL.md"
  ".claude/commands"
  ".claude/agents"
  ".claude/rules"
  ".claude/rules/standards.md"
  ".claude/rules/architecture.md"
  ".claude/rules/testing.md"
  ".claude/rules/commands.md"
  ".claude/rules/dependencies.md"
  ".claude/rules/security.md"
  ".claude/rules/data-model.md"
  ".claude/rules/api-contracts.md"
  ".claude/rules/release.md"
  "init.ps1"
  "init.sh"
)

if [[ "$full" == true ]]; then
  required_paths=("${full_paths[@]}")
  mode="full target harness"
else
  required_paths=("${core_paths[@]}")
  mode="core harness"
fi

echo "Checking $mode files..."
missing=()

for path in "${required_paths[@]}"; do
  if [[ -e "$path" ]]; then
    echo "[ok]      $path"
  else
    echo "[missing] $path"
    missing+=("$path")
  fi
done

if [[ "$full" == true && -e "feature_list.json" ]]; then
  if command -v python3 >/dev/null 2>&1; then
    python3 -m json.tool feature_list.json >/dev/null
    echo "[ok]      feature_list.json is valid JSON"
  elif command -v python >/dev/null 2>&1; then
    python -m json.tool feature_list.json >/dev/null
    echo "[ok]      feature_list.json is valid JSON"
  else
    echo "[skip]    JSON validation requires python3 or python"
  fi
fi

if [[ "${#missing[@]}" -gt 0 ]]; then
  echo ""
  echo "Harness check failed:"
  for item in "${missing[@]}"; do
    echo "- $item"
  done
  echo ""
  echo "This script only checks required files; it does not generate missing harness files."
  echo "To create missing files, ask the agent to use the harness-initializer skill."
  exit 1
fi

if [[ "$strict" == true ]]; then
  echo "[ok]      strict checks passed"
fi

echo ""
echo "Harness check passed."
