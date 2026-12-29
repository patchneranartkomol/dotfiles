export XDG_CONFIG_HOME="$HOME/.config"
export XDG_CACHE_HOME="${XDG_CACHE_HOME:-$HOME/.cache}"

export ZDOTDIR="$XDG_CONFIG_HOME/zsh"
export DOTFILES="$HOME/dotfiles"

if [[ "$OSTYPE" == linux* ]]; then
    export XDG_DATA_HOME="$XDG_CONFIG_HOME/cache"
    export PATH="$XDG_DATA_HOME/gem/ruby/3.0.0/bin:$PATH"
    export PKG_CONFIG_PATH=/usr/local/lib/pkgconfig/
fi
