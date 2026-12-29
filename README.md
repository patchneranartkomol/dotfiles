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
| `git` | A few aliases and a global ignore file |
| `i3`, `X11`, `redshift` | Linux desktop, unmaintained |

My Neovim config lives in
[my kickstart.nvim fork](https://github.com/patchneranartkomol/kickstart.nvim/tree/patch).
The older Vim and Neovim configs are in this repo's git history.

## Setup

On a new Mac:

1. Install [Homebrew](https://brew.sh) and run the "Next steps" it prints at the
   end.
2. Install [Rex](https://www.superlogical.com/rex) and the other apps.

   ```sh
   brew install --cask ghostty claude-code font-dejavu-sans-mono-for-powerline
   ```

3. Install the command-line tools. The second line is for Neovim's language
   servers.

   ```sh
   brew install neovim tmux fzf ripgrep fd bat tree-sitter-cli zsh-syntax-highlighting
   brew install go node python hashicorp/tap/terraform
   ```

4. Run the install script. Do this before opening Claude Code, or the vim setting
   might get skipped.

   ```sh
   git clone https://github.com/patchneranartkomol/dotfiles.git ~/dotfiles
   ~/dotfiles/install.sh
   ```

5. Open a new terminal, run `nvim`, and press `A` to install the plugins.
6. Set up [Rex's theme and font](rex/README.md).
7. Set your name and email in Git.

On Linux, get the same tools from your package manager and do steps 4, 5 and 7.

The script backs up any file it replaces to `<name>.bak-<timestamp>`.

## Vi keys

I use vi keys everywhere I can. There's no single setting for it, so it's spread
across a few files:

| File | Covers |
| --- | --- |
| `zsh/.zshrc` | zsh |
| `user/.inputrc` | bash, psql, irb and anything else on GNU Readline |
| `user/.editrc` | sqlite3, bc and other tools that come with macOS |
| `claude/settings.json` | Claude Code |

## Private settings

Machine-specific stuff stays out of this repo. Environment variables go in
`~/.zprofile`, and aliases and tool setup go in `~/.zshrc`. The zsh config here
loads both.

I try not to keep tokens in either one, since they're plain text and anything I
run can read them. Instead:

- Log in through the tool when it has a login, like `gh auth login`.
- Otherwise, keep the token in the Keychain and use the `with-token` helper:
  `with-token NPM_TOKEN npm publish`. Setup is in `zsh/aliases`.
- For a single project, use a `.env` file. The global `git/ignore` keeps those
  from getting committed.
