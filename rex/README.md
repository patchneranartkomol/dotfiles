# Rex

`init.lua` holds the keybindings and belongs at `~/.config/rex/init.lua`:

```sh
mkdir -p ~/.config/rex
ln -s ~/dotfiles/rex/init.lua ~/.config/rex/init.lua
rex config check
rex config reload
```

## Appearance

As of Rex 1.0.1, theme and font can't be set in `init.lua`. Set them in the
app's Settings:

1. Install the DejaVu Sans Mono for Powerline font.
2. **Themes > Import Theme**: choose `Solarized Dark Patched`, which ships with
   Ghostty in `/Applications/Ghostty.app/Contents/Resources/ghostty/themes/`.
3. **Themes > Dark Mode**: set the dark theme to `Solarized Dark Patched`, and
   set the appearance to dark.
4. **Terminal > Typography**: set the terminal font to
   `DejaVu Sans Mono for Powerline`.
