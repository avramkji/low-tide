# Low Tithe

A muted, low-glare dark theme for long sessions. Soft grey-teal text on deep sea-teal, with calm accents and no pure white anywhere.

Body text sits at about **5:1 contrast**: readable, but well below the 15:1+ of most dark themes, so the screen stops shouting at you after a few hours.

## Install

- **Extensions view:** search for **Low Tithe**, then **Install**.
- **From a `.vsix` file:** `Ctrl+Shift+P` → **Extensions: Install from VSIX…**
- **Turn it on:** `Ctrl+K Ctrl+T` → **Low Tithe**.

### From source

Clone (or fork first, then clone your fork) and build the package yourself. Needs Node.js:

```bash
git clone https://github.com/avramkji/low-tide.git
cd low-tide/vscode
npx @vscode/vsce package --out ../dist/
code --install-extension ../dist/low-tithe-theme-1.0.0.vsix --force
```

For Cursor, use `cursor --install-extension`. On Linux or macOS, `./install.sh` in the repo root also installs the Claude Code versions.

## Palette

| Role | Color | Contrast on background |
| --- | --- | --- |
| Background | `#0d2830` | — |
| Sidebar edges, status bar | `#0a232a` | — |
| Text | `#8b9a9a` | 5.3:1 |
| Comments | `#5d7276` | 3.0:1 (meant to recede) |
| Strings | `#55a096` | 5.0:1 |
| Keywords | `#93a05a` | 5.4:1 |
| Functions | `#6696c4` | 4.9:1 |
| Language constants, cursor | `#bb9c55` | 5.9:1 |
| Types | `#c4825a` | 4.9:1 |
| Numbers | `#bb7aa0` | 4.7:1 |
| Regex, errors | `#c66a62` | 4.1:1 |

The theme sets 169 workbench colors, 35 syntax scopes, and semantic highlighting, so editors, terminals, diffs, and panels all match.

## Also for Claude

The same palette is available for Claude Code in the terminal and the Claude desktop app. See the [Low Tithe repository](https://github.com/avramkji/low-tide).

## Feedback

Found a color that is too bright, too dim, or clashes? [Open an issue](https://github.com/avramkji/low-tide/issues).

## License

MIT
