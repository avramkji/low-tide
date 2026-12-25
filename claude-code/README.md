# Claude setup: Low Tide

**BLUF:** Low Tide has two Claude versions: a JSON theme for Claude Code in the terminal and a small plugin for the Claude desktop app. `./install.sh` copies both. Then pick the theme once with `/theme` in the terminal and start a new desktop session. Edit the files here, not in `~/.claude/`, and re-run the script.

```
claude-code/                        → where it goes                  → how it turns on
├── low-tide.json      [T]          → ~/.claude/themes/low-tide.json → /theme, once
└── desktop/low-tide/  [D]          → ~/.claude/skills/low-tide/     → every new session
```

## 1. What is stored
Each Claude surface reads its theme from a different place, so there are two files.

| Tag | File | Goes to | What it does |
| --- | --- | --- | --- |
| [T] | `low-tide.json` | `~/.claude/themes/low-tide.json` | Terminal theme: dark base plus overrides for text (`#8b9a9a`), accents, diffs and message backgrounds |
| [D] | `desktop/low-tide/` | `~/.claude/skills/low-tide/` | Desktop plugin: on `session.start` it calls `$.theme.set` with the Low Tide colors |
| [D] | `hooks/register.ts` | (inside [D]) | The palette: surfaces, text levels, role and git colors. Edit colors here |
| [D] | `hooks/make-colors.js` | (inside [D]) | Generated helper that turns the palette into the full theme. Do not edit |

## 2. Install on a new machine
The repo script already does the copying; only the "turn on" steps are by hand.

1. Run `./install.sh` from the repo root (see the [root README](../README.md)).
2. **Terminal [T]:** run `claude`, type `/theme`, choose **Low Tide**. It is remembered after that.
3. **Desktop [D]:** open a new Code session in the Claude desktop app. The plugin applies Low Tide when the session starts; sessions that were already open keep the old look.

Only Claude files, no VS Code? Copy them by hand:

```bash
mkdir -p ~/.claude/themes ~/.claude/skills && cp claude-code/low-tide.json ~/.claude/themes/ && rm -rf ~/.claude/skills/low-tide && cp -r claude-code/desktop/low-tide ~/.claude/skills/low-tide
```

## 3. Change a color
Change it in the repo, re-run the script, then reload the surface.

- **Terminal:** edit a key in `low-tide.json` `overrides`, re-run, then `/theme` again (or restart `claude`).
- **Desktop:** edit `register.ts`, re-run, start a new session.
- Keep the same hex values in both files and in `vscode/` so the three look alike.

## 4. Lookup
- **Desktop ignores the theme?** It drops a theme when soft text falls under 3:1 contrast. That is why `register.ts` darkens `role-warning-fill` to `#8f7740`; keep text colors at roughly 5:1–6.5:1.
- **Chat text still bright on desktop:** the Claude Code chat view forces a minimum text lightness on dark themes; settings cannot lower it.
- **Check the copies match the repo:** `diff claude-code/low-tide.json ~/.claude/themes/low-tide.json` and `diff -r claude-code/desktop/low-tide ~/.claude/skills/low-tide` (no output = same).
