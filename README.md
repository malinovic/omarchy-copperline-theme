# Copperline

A clean, macOS-inspired dark theme for [Omarchy](https://omarchy.org): neutral graphite
surfaces, quiet hairline borders, and a single warm copper-peach edge on the focused window.

![Copperline](preview.png)

## Install

```bash
omarchy theme install https://github.com/malinovic/omarchy-copperline-theme
```

## What's inside

| | |
|---|---|
| **Palette** | Graphite backgrounds (`#1E1E1E`) with Apple-style system colours for terminals |
| **Accent** | Warm peach `#EFB080` — window border, menu/launcher highlights, buttons, selections |
| **Shell** | Translucent menu-bar-style bar, frosted popups, menus and launcher with hairline borders |
| **Wallpaper** | *Dunes* — layered graphite hills, clean 4K (3840×2400) |
| **VS Code** | Cursor's original *Anysphere Dark* colours (peach functions match the accent) |
| **Icons** | Yaru blue dark |

## Recommended font

Copperline was designed with **Geist Mono** (fonts are system-wide in Omarchy, so it is not part of the theme):

```bash
omarchy pkg add otf-geist-mono-nerd
omarchy font set "GeistMono Nerd Font"
```

## Notes

- `neovim.lua` adds Xcode-style syntax colours. Omarchy does not load Lua files from themes
  installed via git, so installed copies use Omarchy's generated Neovim colours instead.
  Copy `neovim.lua` into your own theme folder if you want the tweaks.

## Credits & licence

- Theme: MIT — see [`LICENSE`](LICENSE).
- VS Code colours: *Anysphere Dark* © Anysphere, MIT — see [`LICENSE.vscode-anysphere`](LICENSE.vscode-anysphere).
