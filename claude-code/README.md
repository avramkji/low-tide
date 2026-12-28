# Low Tithe for Claude

Claude reads its theme from two places, so Low Tithe ships two files. `./install.sh` in the repo root copies both. Edit them here, never in `~/.claude/`, and run the script again.

| File | Copied to | What it does | Turn it on |
| --- | --- | --- | --- |
| `low-tithe.json` | `~/.claude/themes/low-tithe.json` | Claude Code in the terminal: a dark base with overrides for text (`#8b9a9a`), accents, diffs and message backgrounds | `/theme` → **Low Tithe**, once |
| `desktop/low-tithe/` | `~/.claude/skills/low-tithe/` | Claude desktop app: a small plugin that sets the Low Tithe colors when a session starts. The app colors the whole window from it | Open a new Code session |

Inside the desktop plugin, `hooks/register.ts` holds the palette (surfaces, text levels, role and git colors): edit colors there. `hooks/make-colors.js` turns the palette into the full theme; leave it as it is.

## 1. Install by hand

Claude only, without VS Code? From the repo root:

```bash
mkdir -p ~/.claude/themes ~/.claude/skills/low-tithe && cp claude-code/low-tithe.json ~/.claude/themes/ && cp -R claude-code/desktop/low-tithe/. ~/.claude/skills/low-tithe/
```

Always copy over the installed files. Delete or rename `~/.claude/skills/low-tithe` only while Claude is fully quit: a missing folder strips the theme from every open window at once.

## 2. Change a color

- **Terminal:** edit a key under `overrides` in `low-tithe.json`, run the script, then `/theme` again.
- **Desktop:** edit `register.ts`, run the script, open a new session.
- Use the same hex values here and in `vscode/` so all apps match.

## 3. Troubleshooting

- **Desktop ignores the theme:** it drops a theme whose soft text falls under 3:1 contrast. That is why `register.ts` darkens `role-warning-fill` to `#8f7740`. Keep edited text colors at 5:1–6.5:1.
- **Desktop chat text looks brighter:** the chat view forces a minimum text lightness on dark themes. Settings can't lower it.
- **Installed copies differ from the repo?** No output from these means they match: `diff claude-code/low-tithe.json ~/.claude/themes/low-tithe.json` and `diff -r claude-code/desktop/low-tithe ~/.claude/skills/low-tithe`.
