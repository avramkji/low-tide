<p align="center">
  <img src="vscode/images/icon.png" width="96" alt="Low Tithe icon">
</p>

<h1 align="center">Low Tithe</h1>

<p align="center">A muted, low-glare dark theme for VS Code, Cursor, Claude Code, and the Claude desktop app.</p>

Soft grey-teal text on deep sea-teal, no pure white. Body text sits at about **5:1 contrast** instead of the usual 15:1+, so long sessions are easier on the eyes. One palette, the same in all four apps.

## 1. Install

Needs `git` and bash (Linux, macOS, or WSL). Not on a marketplace yet, so install from this repo:

```bash
git clone https://github.com/avramkji/low-tide.git low-tithe
cd low-tithe
./install.sh
```

The script copies the theme into these folders and changes nothing else. Then turn it on once per app:

| App | Copied to | Turn it on |
| --- | --- | --- |
| VS Code | `~/.vscode/extensions/local.low-tithe-theme-1.0.0/` | `Ctrl+Shift+P` → **Developer: Reload Window**, then `Ctrl+K Ctrl+T` → **Low Tithe** |
| Claude Code (terminal) | `~/.claude/themes/low-tithe.json` | `/theme` → **Low Tithe** |
| Claude desktop app | `~/.claude/skills/low-tithe/` | Open a new Code session. It colors the whole window |

**On a Mac,** use `Cmd` wherever this page says `Ctrl`, and quit Claude with `Cmd+Q`: closing the window leaves it running.

- **Cursor:** `VSCODE_EXT_DIR=~/.cursor/extensions ./install.sh`
- **Editor only, or Windows without WSL:** build a `.vsix` (needs Node.js), then install it. In Cursor use `cursor` instead of `code`. On a Mac, if `code` is not found, run **Shell Command: Install 'code' command in PATH** from the command palette first.

```bash
cd low-tithe/vscode
npx @vscode/vsce package --out ../dist/
code --install-extension ../dist/low-tithe-theme-1.0.0.vsix --force
```

## 2. Update or uninstall

Updating copies over the installed files and never deletes them, so open Claude windows keep their theme.

```bash
cd low-tithe && git pull && ./install.sh
```

To uninstall, **quit Claude first**. The desktop app colors every window from the installed theme, so removing it while Claude runs strips the look from all open windows at once.

```bash
rm -rf ~/.vscode/extensions/local.low-tithe-theme-1.0.0 ~/.cursor/extensions/local.low-tithe-theme-1.0.0 ~/.claude/themes/low-tithe.json ~/.claude/skills/low-tithe
```

Installed from a `.vsix`? Run `code --uninstall-extension local.low-tithe-theme`.

## 3. Change a color

Edit the file in this repo, never the installed copy, then run `./install.sh` again. To keep your own colors, fork the repo first and clone your fork.

| App | Edit | Then |
| --- | --- | --- |
| VS Code / Cursor | `vscode/themes/low-tithe-color-theme.json` | Reload the window |
| Claude Code (terminal) | `overrides` in `claude-code/low-tithe.json` | `/theme` again |
| Claude desktop app | the palette in `claude-code/desktop/low-tithe/hooks/register.ts` | Open a new session |

Use the same hex values in all three so the apps keep matching. Claude details: [claude-code/README.md](claude-code/README.md).

## 4. Troubleshooting

| Problem | Fix |
| --- | --- |
| Low Tithe is listed twice | An old copy is left over. Quit Claude, run the uninstall command, then install once |
| A Claude window lost its theme | The theme was removed while Claude was running. Quit Claude and start it again |
| Claude desktop ignores the theme | It drops a theme whose soft text falls under 3:1 contrast. Keep edited text colors at 5:1–6.5:1 |
| Claude desktop chat text looks brighter | The chat view forces a minimum text lightness on dark themes. Settings can't lower it |
| `./install.sh: Permission denied` | Run `chmod +x install.sh` |

## 5. Palette

| Role | Color | Contrast on background |
| --- | --- | --- |
| Background | `#0d2830` | — |
| Edges, status bar | `#0a232a` | — |
| Text | `#8b9a9a` | 5.3:1 |
| Comments | `#5d7276` | 3.0:1 (meant to recede) |
| Strings | `#55a096` | 5.0:1 |
| Keywords | `#93a05a` | 5.4:1 |
| Functions | `#6696c4` | 4.9:1 |
| Types | `#c4825a` | 4.9:1 |
| Numbers | `#bb7aa0` | 4.7:1 |
| Constants, cursor | `#bb9c55` | 5.9:1 |
| Regex, errors | `#c66a62` | 4.1:1 |

## Feedback and license

A color too bright, too dim, or clashing? [Open an issue](https://github.com/avramkji/low-tide/issues). Released under the [MIT License](LICENSE).
