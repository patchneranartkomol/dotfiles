# dotfiles

Configs for the tools I use, collected over several years and a few machines.
Some are current, and some are left over from older setups.

I mostly work on a Mac these days. The Linux configs are from my homelab and
older machines. I'm not maintaining them right now, but I'm keeping them in case
I come back to them.

| Config | Status |
| --- | --- |
| `rex`, `ghostty` | Current, macOS |
| `zsh`, `tmux`, `user` (inputrc, editrc) | Current, shared by macOS and Linux |
| `claude` | Claude Code editor mode only |
| `i3`, `X11`, `redshift` | Linux desktop, unmaintained |

My Neovim config lives in
[my kickstart.nvim fork](https://github.com/patchneranartkomol/kickstart.nvim/tree/patch).
The older Vim and Neovim configs are in this repo's git history.

## Setup

On a Mac, install [Homebrew](https://brew.sh) and the tools these configs use:

```sh
brew install neovim tmux fzf ripgrep fd bat tree-sitter-cli zsh-syntax-highlighting
```

Then, on macOS or Linux:

```sh
git clone https://github.com/patchneranartkomol/dotfiles.git ~/dotfiles
~/dotfiles/install.sh
```

`install.sh` links the shell and tmux configs and clones the Neovim config if
there isn't one. It copies the Rex and Ghostty configs on macOS, and links the
desktop configs on Linux. Files it replaces are kept as `<name>.bak-<timestamp>`.

Rex's theme and font are set in the app: see [rex/README.md](rex/README.md).

## Vi keys

There's no system-wide setting for vi keys, so each input library has its own:

| File | Covers |
| --- | --- |
| `zsh/.zshrc` (`bindkey -v`) | zsh |
| `user/.inputrc` | GNU Readline tools, such as bash, psql and irb |
| `user/.editrc` | libedit tools that ship with macOS, such as sqlite3 and bc |
| `claude/settings.json` | Claude Code. If `~/.claude/settings.json` already exists, add `"editorMode": "vim"` to it by hand |

## Private settings

Tokens and work settings go in `~/.zshrc`, which stays out of this repo and is
loaded by `zsh/.zshrc`.
