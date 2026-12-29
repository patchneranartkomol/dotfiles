# ZDOTDIR stops zsh from reading ~/.zprofile, where Mac installers add setup lines
[ -r "$HOME/.zprofile" ] && source "$HOME/.zprofile"
