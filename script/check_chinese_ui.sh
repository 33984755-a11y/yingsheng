#!/usr/bin/env bash
set -euo pipefail

ROOT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")/.." && pwd)"
cd "$ROOT_DIR"

FILES=(
  Sources/Yingsheng/YingshengApp.swift
  Sources/Yingsheng/YingshengSoundEngine.swift
  Sources/Yingsheng/RecentSessionStore.swift
)

forbidden_patterns=(
  'MenuBarExtra\("Yingsheng"'
  'Window\("Yingsheng'
  'Text\("布谷'
  'Update available'
  'Keep Mac awake'
  'Toggle\("Watch coding agents"'
  'Alert volume'
  'Sound pack'
  'Status sounds'
  'Recent sessions'
  'No active sessions'
  'Manage agents'
  'Button\("Check for updates"'
  'Quit Yingsheng'
  'Enable Accessibility'
  'Enable all detected'
  'Disable all'
  'Detected on this Mac'
  'Not installed'
  'Update check failed'
  'Yingsheng is up to date'
  'session started'
  'turn complete'
  'turn failed'
  'needs your input'
  'return "System"'
  'return "Yingsheng Pack"'
  'return "Custom"'
  'title: cwd != nil \? "Running…"'
  '"Claude session"'
  '"Codex session"'
)

failed=0
for pattern in "${forbidden_patterns[@]}"; do
  if rg -n "$pattern" "${FILES[@]}"; then
    failed=1
  fi
done

if (( failed )); then
  echo "Chinese UI audit failed: user-visible English or the old product name remains." >&2
  exit 1
fi

echo "Chinese UI audit passed."
