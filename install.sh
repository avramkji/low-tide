#!/usr/bin/env bash
# Copy Low Tithe into VS Code / Cursor and Claude. Re-runnable.
set -euo pipefail
here="$(cd "$(dirname "$0")" && pwd)"
exts="${VSCODE_EXT_DIR:-$HOME/.vscode/extensions}"
mkdir -p "$exts" "$HOME/.claude/themes" "$HOME/.claude/skills"

# Remove copies left from the old Low Tide name.
rm -rf "$exts/local.low-tide-theme-1.0.0" "$HOME/.claude/themes/low-tide.json" "$HOME/.claude/skills/low-tide"

rm -rf "$exts/local.low-tithe-theme-1.0.0"
cp -r "$here/vscode" "$exts/local.low-tithe-theme-1.0.0"

cp "$here/claude-code/low-tithe.json" "$HOME/.claude/themes/low-tithe.json"
rm -rf "$HOME/.claude/skills/low-tithe"
cp -r "$here/claude-code/desktop/low-tithe" "$HOME/.claude/skills/low-tithe"

echo "Done. Reload VS Code, pick Low Tithe with Ctrl+K Ctrl+T, then /theme in Claude Code."
