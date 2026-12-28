<p align="center">
  <img src="vscode/images/icon.png" width="96" alt="Low Tithe icon">
</p>

<h1 align="center">Low Tithe</h1>

<p align="center">A muted, low-glare dark theme for VS Code, Cursor, Claude Code, and the Claude desktop app.</p>

Soft grey-teal text on deep sea-teal, with calm accents and no pure white. Body text sits at about **5:1 contrast**, well below the 15:1+ of most dark themes, so long sessions are easier on the eyes. One palette, four apps, all matching.

## Contents

1. [What you get](#1-what-you-get)
2. [Quick install](#2-quick-install)
3. [Other ways to install](#3-other-ways-to-install)
4. [Turn it on](#4-turn-it-on)
5. [Update or uninstall](#5-update-or-uninstall)
6. [Change a color](#6-change-a-color)
7. [Work computers and managed Claude](#7-work-computers-and-managed-claude)
8. [Troubleshooting](#8-troubleshooting)
9. [Palette](#9-palette)

## 1. What you get

| App | File in this repo | Installed to |
| --- | --- | --- |
| VS Code | `vscode/` | `~/.vscode/extensions/local.low-tithe-theme-1.0.0/` |
| Cursor | `vscode/` | `~/.cursor/extensions/local.low-tithe-theme-1.0.0/` |
| Claude Code (terminal) | `claude-code/low-tithe.json` | `~/.claude/themes/low-tithe.json` |
| Claude desktop app | `claude-code/desktop/low-tithe/` | `~/.claude/skills/low-tithe/` |

The theme is not published on any marketplace yet (VS Code Marketplace, Open VSX, or a Claude plugin marketplace). For now, install it from this repo with one of the routes below.

## 2. Quick install

Needs `git` and bash (Linux, macOS, or WSL on Windows).

```bash
git clone https://github.com/avramkji/low-tide.git
cd low-tide
./install.sh
```

This copies the theme into VS Code and Claude. It does not touch your other settings. Next, [turn it on](#4-turn-it-on).

**Using Cursor?** Point the script at Cursor's folder:

```bash
VSCODE_EXT_DIR=~/.cursor/extensions ./install.sh
```

## 3. Other ways to install

Pick the one that fits.

| I want to… | Route |
| --- | --- |
| Use it as is | [Quick install](#2-quick-install) |
| Keep my own color changes | [A. Fork](#a-fork-and-install-your-copy) |
| Install only the editor theme, or I'm on Windows without WSL | [B. Build a `.vsix`](#b-build-and-install-a-vsix) |

### A. Fork and install your copy

1. Click **Fork** at the top of this page.
2. Clone your fork (replace `YOUR-USER`) and install:

```bash
git clone https://github.com/YOUR-USER/low-tide.git
cd low-tide
git remote add upstream https://github.com/avramkji/low-tide.git
./install.sh
```

To pull in later changes from this repo:

```bash
git pull upstream main
./install.sh
```

### B. Build and install a `.vsix`

A `.vsix` is a packaged editor extension. Needs Node.js. Works on any OS.

```bash
git clone https://github.com/avramkji/low-tide.git
cd low-tide/vscode
npx @vscode/vsce package --out ../dist/
code --install-extension ../dist/low-tithe-theme-1.0.0.vsix --force
```

- **Cursor:** use `cursor --install-extension` instead of `code`.
- **No terminal command?** `Ctrl+Shift+P` → **Extensions: Install from VSIX…** → pick the file in `dist/`.

## 4. Turn it on

Each app needs one step after installing.

| App | Step |
| --- | --- |
| VS Code / Cursor | `Ctrl+Shift+P` → **Developer: Reload Window**, then `Ctrl+K Ctrl+T` → **Low Tithe** |
| Claude Code (terminal) | Type `/theme` → **Low Tithe**. It is remembered after that |
| Claude desktop app | Open a **new** Code session. Sessions that were already open keep the old look |

## 5. Update or uninstall

**Update:** pull the latest version, then install again.

```bash
cd low-tide
git pull
./install.sh
```

For a `.vsix` install, rebuild and reinstall with the commands in [route B](#b-build-and-install-a-vsix). `--force` replaces the old copy.

`install.sh` copies files over the installed ones and never deletes first, so Claude sessions that are already open keep their theme while you update.

**Switching from the old Low Tide name:** the theme used to be called Low Tide. The colors are the same, but Claude loads it by name, so switch once:

1. Run `./install.sh`. It installs Low Tithe next to Low Tide and leaves the old copy alone.
2. Open a **new** Code session in the Claude desktop app, and pick **Low Tithe** with `/theme` in Claude Code and `Ctrl+K Ctrl+T` in VS Code.
3. Once it looks right, remove the old copies. The script prints the exact command; it is:

```bash
rm -rf ~/.vscode/extensions/local.low-tide-theme-1.0.0 ~/.claude/themes/low-tide.json ~/.claude/skills/low-tide
```

Don't remove the old copy before step 2: an open session loses its theme the moment its folder disappears.

**Uninstall:**

```bash
rm -rf ~/.vscode/extensions/local.low-tithe-theme-1.0.0 ~/.cursor/extensions/local.low-tithe-theme-1.0.0
rm -f ~/.claude/themes/low-tithe.json
rm -rf ~/.claude/skills/low-tithe
```

- **Installed from a `.vsix`:** `code --uninstall-extension local.low-tithe-theme` (or `cursor --uninstall-extension …`).

Then pick another theme in each app.

## 6. Change a color

Edit the file in this repo, never the installed copy, then run `./install.sh` again and reload the app.

| App | Edit | Then |
| --- | --- | --- |
| VS Code / Cursor | `vscode/themes/low-tithe-color-theme.json` | Reload Window |
| Claude Code (terminal) | a key under `overrides` in `claude-code/low-tithe.json` | `/theme` again |
| Claude desktop app | the palette in `claude-code/desktop/low-tithe/hooks/register.ts` | Start a new session |

Use the same hex values in all three so the apps keep matching. More detail on the Claude files: [claude-code/README.md](claude-code/README.md).

## 7. Work computers and managed Claude

Companies can set **managed settings**: rules from an admin that override your own Claude settings. If they block Low Tithe, the theme simply doesn't apply. Nothing breaks.

| Admin policy | What you'll see |
| --- | --- |
| Only admin hooks, or no hooks (`allowManagedHooksOnly`, `disableAllHooks`) | The desktop theme is copied, but never applies |
| A fixed list of plugins | Only the admin's plugins run |

- **Check what applies to you:** run `/status` in Claude Code. It shows whether managed settings are active.
- **If it's blocked:** ask your IT or Claude admin before using it. Please don't work around company policy.
- **Also check your employer's own rules:** some workplaces need approval for any add-on, even one Claude allows.

## 8. Troubleshooting

| Problem | Fix |
| --- | --- |
| **Low Tithe** shows twice in the theme list | An old copy is left over. Delete the folders in [Uninstall](#5-update-or-uninstall), then install once |
| Both **Low Tide** and **Low Tithe** are listed | You're mid-switch from the old name. Finish the [switch steps](#5-update-or-uninstall) |
| An open Claude session lost its theme | Its theme folder was removed while it was open. Open a new session |
| Claude desktop ignores the theme | The app drops any theme whose soft text falls below 3:1 contrast. Keep text colors around 5:1 to 6.5:1 if you edit them |
| Claude desktop chat text still looks bright | The chat view forces a minimum text lightness on dark themes. Settings can't lower it |
| `./install.sh: Permission denied` | Run `chmod +x install.sh`, then try again |
| Cursor doesn't show the theme | Use `VSCODE_EXT_DIR=~/.cursor/extensions ./install.sh`, or install the `.vsix` with `cursor --install-extension` |

**Check that your installed copies match the repo** (no output means they match):

```bash
diff -r vscode ~/.vscode/extensions/local.low-tithe-theme-1.0.0
diff claude-code/low-tithe.json ~/.claude/themes/low-tithe.json
diff -r claude-code/desktop/low-tithe ~/.claude/skills/low-tithe
```

## 9. Palette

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

Found a color that's too bright, too dim, or clashing? [Open an issue](https://github.com/avramkji/low-tide/issues). Released under the [MIT License](LICENSE).
