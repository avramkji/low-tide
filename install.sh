#!/usr/bin/env bash
# Copy Low Tithe into VS Code / Cursor and Claude. Re-runnable.
# Files are copied over the installed ones in place, never deleted first,
# so Claude sessions that are already open keep their theme.
set -euo pipefail
here="$(cd "$(dirname "$0")" && pwd)"
exts="${VSCODE_EXT_DIR:-$HOME/.vscode/extensions}"

# copy_over SRC DST: copy SRC's contents over DST without removing DST first.
copy_over() { mkdir -p "$2" && cp -R "$1/." "$2/"; }

copy_over "$here/vscode" "$exts/local.low-tithe-theme-1.0.0"

mkdir -p "$HOME/.claude/themes"
cp "$here/claude-code/low-tithe.json" "$HOME/.claude/themes/low-tithe.json"
copy_over "$here/claude-code/desktop/low-tithe" "$HOME/.claude/skills/low-tithe"

echo "Done."
echo "- VS Code / Cursor: reload the window, then Ctrl+K Ctrl+T (Mac: Cmd+K Cmd+T) -> Low Tithe."
echo "- Claude Code terminal: /theme -> Low Tithe."
echo "- Claude desktop: open a NEW Code session (open ones keep their current look)."
