# Low Tide

**BLUF:** Low Tide is a muted, low-glare dark theme for VS Code, Claude Code in the terminal, and the Claude desktop app. Clone this repo, run `./install.sh`, then turn the theme on in each app. Edit the files here, not the copies under your home folder, and re-run the script.

```
this repo                         → where it goes                              → how it turns on
├── vscode/                       → ~/.vscode/extensions/local.low-tide-theme-1.0.0/ → Ctrl+K Ctrl+T, Low Tide
├── claude-code/low-tide.json     → ~/.claude/themes/low-tide.json             → /theme, once
└── claude-code/desktop/low-tide/ → ~/.claude/skills/low-tide/                 → every new desktop session
```

## 1. What is stored
Each app reads its theme from a different place, so the same colors live in three files.

| Tag | Path | Goes to | What it does |
| --- | --- | --- | --- |
| [V] | `vscode/` | `~/.vscode/extensions/local.low-tide-theme-1.0.0/` | VS Code / Cursor color theme. Soft text `#8b9a9a` on `#0d2830` |
| [T] | `claude-code/low-tide.json` | `~/.claude/themes/low-tide.json` | Claude Code terminal theme |
| [D] | `claude-code/desktop/low-tide/` | `~/.claude/skills/low-tide/` | Claude desktop plugin. Applies Low Tide when a session starts |

Claude-only steps: [claude-code/README.md](claude-code/README.md).

## 2. Install
The script copies the three themes. It does not change your other VS Code settings.

1. Clone this repo.
2. Run `./install.sh`.
3. Reload VS Code (`Ctrl+Shift+P` → Developer: Reload Window), then pick **Low Tide** with `Ctrl+K Ctrl+T` if it is not already active.
4. In Claude Code, type `/theme` and choose **Low Tide**.
5. Open a new Code session in the Claude desktop app.

Cursor uses `~/.cursor/extensions/` instead of `~/.vscode/extensions/`. Point the script there with `VSCODE_EXT_DIR`.

## 3. Change a color
Change it in this repo, re-run `./install.sh`, then reload the app.

- **VS Code [V]:** edit `vscode/themes/low-tide-color-theme.json`.
- **Terminal [T]:** edit a key in `claude-code/low-tide.json` `overrides`, then `/theme` again.
- **Desktop [D]:** edit `claude-code/desktop/low-tide/hooks/register.ts`, then start a new session.
- Keep the same hex values in all three so the surfaces look alike.

## 4. Lookup
- Other editor folders: `VSCODE_EXT_DIR` (Cursor: `~/.cursor/extensions`).
- Check the copies match the repo: `diff -r vscode ~/.vscode/extensions/local.low-tide-theme-1.0.0`, `diff claude-code/low-tide.json ~/.claude/themes/low-tide.json`, and `diff -r claude-code/desktop/low-tide ~/.claude/skills/low-tide` (no output = same).
- Desktop ignores a theme when soft text falls under 3:1 contrast. That is why `register.ts` darkens `role-warning-fill` to `#8f7740`.
