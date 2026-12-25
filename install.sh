#!/usr/bin/env bash
# Copy Low Tide into VS Code / Cursor and Claude. Re-runnable.
set -euo pipefail
here="$(cd "$(dirname "$0")" && pwd)"
exts="${VSCODE_EXT_DIR:-$HOME/.vscode/extensions}"
mkdir -p "$exts" "$HOME/.claude/themes" "$HOME/.claude/skills"

rm -rf "$exts/local.low-tide-theme-1.0.0"
cp -r "$here/vscode" "$exts/local.low-tide-theme-1.0.0"

cp "$here/claude-code/low-tide.json" "$HOME/.claude/themes/low-tide.json"
rm -rf "$HOME/.claude/skills/low-tide"
cp -r "$here/claude-code/desktop/low-tide" "$HOME/.claude/skills/low-tide"

echo "Done. Reload VS Code, pick Low Tide with Ctrl+K Ctrl+T, then /theme in Claude Code."
