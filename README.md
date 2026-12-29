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
| `git` | Global ignore file for `.env` files |
| `i3`, `X11`, `redshift` | Linux desktop, unmaintained |

My Neovim config lives in
[my kickstart.nvim fork](https://github.com/patchneranartkomol/kickstart.nvim/tree/patch).
The older Vim and Neovim configs are in this repo's git history.

## Setup

On a new Mac, in this order:

1. Install [Homebrew](https://brew.sh), which also installs Apple's command
   line tools, including git. Then run the "Next steps" commands it prints, so
   that `brew` works in the same terminal.
2. Install [Rex](https://www.superlogical.com/rex), then the other apps and the
   terminal font. Rex imports its theme from a file inside Ghostty.

   ```sh
   brew install --cask ghostty claude-code font-dejavu-sans-mono-for-powerline
   ```

3. Install the command-line tools. Neovim uses Go, Node and Python to
   install its language servers, so skip any that a version manager provides.
   Its Terraform support needs the `terraform` command.

   ```sh
   brew install neovim tmux fzf ripgrep fd bat tree-sitter-cli zsh-syntax-highlighting
   brew install go node python hashicorp/tap/terraform
   ```

4. Run the setup script before opening Claude Code, because it won't overwrite an
   existing Claude Code settings file.

   ```sh
   git clone https://github.com/patchneranartkomol/dotfiles.git ~/dotfiles
   ~/dotfiles/install.sh
   ```

5. Open a new terminal and run `nvim`. The first start downloads plugins and
   language servers.
6. Set Rex's theme and font in the app: see [rex/README.md](rex/README.md).
7. Set `user.name` and `user.email` in Git.

On Linux, install the same tools with the system package manager, then do steps
4, 5 and 7.

`install.sh` links the shell and tmux configs and clones the Neovim config if
there isn't one. It copies the Rex and Ghostty configs on macOS, and links the
desktop configs on Linux. Files it replaces are kept as `<name>.bak-<timestamp>`.

## Vi keys

There's no system-wide setting for vi keys, so each input library has its own:

| File | Covers |
| --- | --- |
| `zsh/.zshrc` (`bindkey -v`) | zsh |
| `user/.inputrc` | GNU Readline tools, such as bash, psql and irb |
| `user/.editrc` | libedit tools that ship with macOS, such as sqlite3 and bc |
| `claude/settings.json` | Claude Code. If `~/.claude/settings.json` already exists, add `"editorMode": "vim"` to it by hand |

## Private settings

Nothing private belongs in this repo. The shell config loads two local files if
they exist:

| File | Use it for |
| --- | --- |
| `~/.zprofile` | Environment variables and `PATH` changes, set once at login |
| `~/.zshrc` | Aliases, functions and tool setup for interactive shells |

Avoid putting tokens in either one. They would sit there in plain text, and every
program started from the shell could read them. In order of preference:

1. Sign in with the tool itself, such as `gh auth login` or `gcloud auth login`.
2. Keep the token in a password manager or the macOS Keychain, and load it only
   for the command that needs it. On a Mac, `with-token` in `zsh/aliases` does
   this with the Keychain: `with-token NPM_TOKEN npm publish`.
3. For one project, use an `.env` file. `git/ignore` keeps those out of every
   repo, unless you add one with `git add -f`.
