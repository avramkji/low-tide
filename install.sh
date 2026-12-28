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
echo "- VS Code / Cursor: reload the window, then Ctrl+K Ctrl+T -> Low Tithe."
echo "- Claude Code terminal: /theme -> Low Tithe."
echo "- Claude desktop: open a NEW Code session (open ones keep their current look)."

old=()
[ -d "$exts/local.low-tide-theme-1.0.0" ] && old+=("$exts/local.low-tide-theme-1.0.0")
[ -f "$HOME/.claude/themes/low-tide.json" ] && old+=("$HOME/.claude/themes/low-tide.json")
[ -d "$HOME/.claude/skills/low-tide" ] && old+=("$HOME/.claude/skills/low-tide")
if [ ${#old[@]} -gt 0 ]; then
  echo
  echo "Old Low Tide copies are still installed and were left alone:"
  printf '  %s\n' "${old[@]}"
  echo "Once a new session looks right with Low Tithe, remove them with:"
  printf '  rm -rf'; printf ' "%s"' "${old[@]}"; echo
fi
