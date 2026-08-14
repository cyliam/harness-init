#!/usr/bin/env bash
set -euo pipefail

strict=false
if [[ "${1:-}" == "--strict" || "${1:-}" == "-Strict" ]]; then
  strict=true
fi

required_paths=(
  "AGENTS.md"
  "CLAUDE.md"
  "README.md"
  ".codex/skills/harness-initializer/SKILL.md"
  ".claude/skills/harness-initializer/SKILL.md"
  "init.ps1"
  "init.sh"
)

echo "Checking AI agent harness files..."

missing=()

for path in "${required_paths[@]}"; do
  if [[ -e "$path" ]]; then
    echo "[ok]      $path"
  else
    echo "[missing] $path"
    missing+=("$path")
  fi
done

if [[ "${#missing[@]}" -gt 0 ]]; then
  echo ""
  echo "Harness check failed:"
  for item in "${missing[@]}"; do
    echo "- $item"
  done
  exit 1
fi

if [[ "$strict" == true ]]; then
  echo "[ok]      strict checks passed"
fi

echo ""
echo "Harness check passed."
