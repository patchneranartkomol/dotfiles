#!/bin/bash
# Sets up these configs on macOS or Linux. Safe to re-run: existing files are
# moved to <name>.bak-<timestamp> before being replaced by links.
set -euo pipefail

DOTFILES="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
CONFIG="${XDG_CONFIG_HOME:-$HOME/.config}"
STAMP="$(date +%Y%m%d%H%M%S)"

link() {
  local src="$DOTFILES/$1" dst="$2"
  [ "$(readlink "$dst" || true)" = "$src" ] && return
  mkdir -p "$(dirname "$dst")"
  if [ -L "$dst" ]; then
    rm "$dst"
  elif [ -e "$dst" ]; then
    mv "$dst" "$dst.bak-$STAMP"
    echo "backed up $dst to $dst.bak-$STAMP"
  fi
  ln -s "$src" "$dst"
  echo "linked $dst"
}

# For app configs that don't need to stay linked to this repo.
copy_if_missing() {
  local src="$DOTFILES/$1" dst="$2"
  if [ -e "$dst" ]; then
    echo "kept existing $dst"
    return
  fi
  mkdir -p "$(dirname "$dst")"
  cp "$src" "$dst"
  echo "copied $dst"
}

link zsh/.zshenv "$HOME/.zshenv"
link zsh/.zprofile "$CONFIG/zsh/.zprofile"
link zsh/.zshrc "$CONFIG/zsh/.zshrc"
link zsh/aliases "$CONFIG/zsh/aliases"
link zsh/external "$CONFIG/zsh/external"
link tmux/.tmux.conf "$HOME/.tmux.conf"
link user/.inputrc "$HOME/.inputrc"
link user/.editrc "$HOME/.editrc"

copy_if_missing git/config "$CONFIG/git/config"
copy_if_missing git/ignore "$CONFIG/git/ignore"
copy_if_missing claude/settings.json "$HOME/.claude/settings.json"

if [ -e "$CONFIG/nvim" ]; then
  echo "kept existing $CONFIG/nvim"
else
  git clone -b patch https://github.com/patchneranartkomol/kickstart.nvim.git "$CONFIG/nvim"
fi

case "$(uname -s)" in
  Darwin)
    copy_if_missing rex/init.lua "$CONFIG/rex/init.lua"
    copy_if_missing ghostty/config "$CONFIG/ghostty/config"
    ;;
  Linux)
    link X11 "$CONFIG/X11"
    link i3 "$CONFIG/i3"
    link redshift/redshift.conf "$CONFIG/redshift.conf"
    ;;
esac
