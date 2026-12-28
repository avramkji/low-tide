# Low Tithe

**BLUF:** Low Tithe is a muted, low-glare dark theme for VS Code, Claude Code in the terminal, and the Claude desktop app. Clone this repo, run `./install.sh`, then turn the theme on in each app. Edit the files here, not the copies under your home folder, and re-run the script.

```
this repo                          → where it goes                                     → how it turns on
├── vscode/                        → ~/.vscode/extensions/local.low-tithe-theme-1.0.0/ → Ctrl+K Ctrl+T, Low Tithe
├── claude-code/low-tithe.json     → ~/.claude/themes/low-tithe.json                   → /theme, once
└── claude-code/desktop/low-tithe/ → ~/.claude/skills/low-tithe/                       → every new desktop session
```

## 1. What is stored
Each app reads its theme from a different place, so the same colors live in three files.

| Tag | Path | Goes to | What it does |
| --- | --- | --- | --- |
| [V] | `vscode/` | `~/.vscode/extensions/local.low-tithe-theme-1.0.0/` | VS Code / Cursor color theme. Soft text `#8b9a9a` on `#0d2830` |
| [T] | `claude-code/low-tithe.json` | `~/.claude/themes/low-tithe.json` | Claude Code terminal theme |
| [D] | `claude-code/desktop/low-tithe/` | `~/.claude/skills/low-tithe/` | Claude desktop plugin. Applies Low Tithe when a session starts |

Claude-only steps: [claude-code/README.md](claude-code/README.md).

## 2. Install
Pick one route: clone to use it as is, fork to keep your own color changes, or build a `.vsix` package. `install.sh` needs bash (Linux, macOS, or WSL on Windows) and does not change your other VS Code settings.

**A. Clone and install**

```bash
git clone https://github.com/avramkji/low-tide.git
cd low-tide
./install.sh
```

**B. Fork, then install your copy.** Click **Fork** at the top of the GitHub page, then (replace `YOUR-USER`):

```bash
git clone https://github.com/YOUR-USER/low-tide.git
cd low-tide
git remote add upstream https://github.com/avramkji/low-tide.git
./install.sh
```

Later, pull in new upstream changes with `git pull upstream main`, then re-run `./install.sh`.

**C. Build and install a `.vsix` (VS Code / Cursor only).** Needs Node.js.

```bash
cd low-tide/vscode
npx @vscode/vsce package --out ../dist/
code --install-extension ../dist/low-tithe-theme-1.0.0.vsix --force
```

For Cursor, use `cursor --install-extension` instead of `code`.

**Then turn it on**

1. Reload VS Code (`Ctrl+Shift+P` → Developer: Reload Window), then pick **Low Tithe** with `Ctrl+K Ctrl+T`.
2. In Claude Code, type `/theme` and choose **Low Tithe**.
3. Open a new Code session in the Claude desktop app.

**Claude desktop plugin only, without cloning:** in Claude Code run

```
/plugin install low-tithe --marketplace avramkji/low-tide
```

**Cursor with `install.sh`:** Cursor reads `~/.cursor/extensions/`, so run `VSCODE_EXT_DIR=~/.cursor/extensions ./install.sh`.

## 3. Change a color
Change it in this repo, re-run `./install.sh`, then reload the app.

- **VS Code [V]:** edit `vscode/themes/low-tithe-color-theme.json`.
- **Terminal [T]:** edit a key in `claude-code/low-tithe.json` `overrides`, then `/theme` again.
- **Desktop [D]:** edit `claude-code/desktop/low-tithe/hooks/register.ts`, then start a new session.
- Keep the same hex values in all three so the surfaces look alike.

## 4. Lookup
- Other editor folders: `VSCODE_EXT_DIR` (Cursor: `~/.cursor/extensions`).
- Check the copies match the repo: `diff -r vscode ~/.vscode/extensions/local.low-tithe-theme-1.0.0`, `diff claude-code/low-tithe.json ~/.claude/themes/low-tithe.json`, and `diff -r claude-code/desktop/low-tithe ~/.claude/skills/low-tithe` (no output = same).
- Desktop ignores a theme when soft text falls under 3:1 contrast. That is why `register.ts` darkens `role-warning-fill` to `#8f7740`.
