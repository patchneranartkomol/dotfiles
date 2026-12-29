# Homebrew isn't on the default PATH on Apple Silicon
[ -x /opt/homebrew/bin/brew ] && eval "$(/opt/homebrew/bin/brew shellenv)"

typeset -U path
path=("$HOME/bin" $path "$HOME/.local/bin")
export PATH

# Set here, not in .zshenv, because /etc/zshrc on macOS overrides these
HISTFILE="$ZDOTDIR/.zhistory"
HISTSIZE=10000
SAVEHIST=10000

PROMPT='%n@%m %1~ %# '

if (( $+commands[nvim] )); then
    export EDITOR=nvim
else
    export EDITOR=vim
fi
export VISUAL="$EDITOR"

source "$ZDOTDIR/aliases"

[ -r "$XDG_CONFIG_HOME/cache/lscolors.sh" ] && source "$XDG_CONFIG_HOME/cache/lscolors.sh"

fpath=($ZDOTDIR/external $fpath)

autoload -Uz compinit; compinit
# autocomplete hidden files
_comp_options+=(globdots)
source "$ZDOTDIR/external/completion.zsh"

autoload -Uz cursor_mode && cursor_mode

# Push the current directory visited onto the stack
setopt AUTO_PUSHD
# Do not store duplicate directories in stack
setopt PUSHD_IGNORE_DUPS
# Do not print the directory stack after pushd or popd
setopt PUSHD_SILENT

# vi bindings
bindkey -v
export KEYTIMEOUT=1

zmodload zsh/complist
bindkey -M menuselect 'h' vi-backward-char
bindkey -M menuselect 'k' vi-up-line-or-history
bindkey -M menuselect 'l' vi-forward-char
bindkey -M menuselect 'j' vi-down-line-or-history

autoload -Uz edit-command-line
zle -N edit-command-line
bindkey -M vicmd v edit-command-line

if (( $+commands[fzf] )); then
    if (( $+commands[rg] )); then
        export FZF_DEFAULT_COMMAND="rg --files --hidden --glob '!.git'"
        export FZF_CTRL_T_COMMAND="$FZF_DEFAULT_COMMAND"
    fi
    # `fzf --zsh` needs 0.48 or later; older Linux packages ship files instead
    if fzf_init="$(fzf --zsh 2>/dev/null)"; then
        eval "$fzf_init"
    elif [ -r /usr/share/fzf/key-bindings.zsh ]; then
        source /usr/share/fzf/completion.zsh
        source /usr/share/fzf/key-bindings.zsh
    fi
    unset fzf_init
fi

# Zsh does not read .inputrc for beep/bell settings
# Turn off all beeps
unsetopt BEEP
# Turn off autocomplete beeps
unsetopt LIST_BEEP

# bat utility theme
export BAT_THEME="Solarized (dark)"

(( $+commands[rbenv] )) && eval "$(rbenv init - zsh)"

# startx immediately after login
if [[ "$OSTYPE" == linux* && "$(tty)" == "/dev/tty1" ]]; then
    pgrep i3 || exec startx "$XDG_CONFIG_HOME/X11/.xinitrc"
fi

# Private, machine-specific settings (tokens, work tools). Never commit these.
[ -r "$HOME/.zshrc" ] && source "$HOME/.zshrc"

for highlighter in \
    "${HOMEBREW_PREFIX:-/opt/homebrew}/share/zsh-syntax-highlighting/zsh-syntax-highlighting.zsh" \
    /usr/share/zsh/plugins/zsh-syntax-highlighting/zsh-syntax-highlighting.zsh \
    /usr/share/zsh-syntax-highlighting/zsh-syntax-highlighting.zsh; do
    [ -r "$highlighter" ] && source "$highlighter" && break
done
unset highlighter
