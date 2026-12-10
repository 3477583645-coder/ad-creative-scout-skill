#!/usr/bin/env bash
set -euo pipefail

SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
SRC_DIR="$SCRIPT_DIR/skills/ad-creative-scout"
TARGET_BASE="${HOME}/.gemini/config/skills"
TARGET_DIR="${TARGET_BASE}/ad-creative-scout"

if [ ! -f "$SRC_DIR/SKILL.md" ]; then
  echo "Error: Could not find $SRC_DIR/SKILL.md"
  exit 1
fi

mkdir -p "$TARGET_BASE"
rm -rf "$TARGET_DIR"
cp -R "$SRC_DIR" "$TARGET_DIR"

echo "✅ Installed ad-creative-scout skill to: $TARGET_DIR"
echo "Open a new Antigravity conversation and start using it right away!"
echo "For ChatGPT setup, see: $TARGET_DIR/references/chatgpt-instructions.md"
