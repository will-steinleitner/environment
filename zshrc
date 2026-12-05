# Exports
export TERM="xterm-256color"
export LANG="en_US.UTF-8"
export LC_CTYPE="en_US.UTF-8"
export LC_ALL="en_US.UTF-8"
export EDITOR=nvim
export PATH=$PATH:/usr/local/go/bin
export PATH=$PATH:$(go env GOPATH)/bin
export PATH="/opt/homebrew/bin:${PATH}"

# Directory color
export LS_COLORS="di=38;5;68"

# Oh My Zsh installation path
export ZSH="$HOME/.oh-my-zsh"
export ZSH_COMPDUMP=$ZSH/cache/.zcompdump-$HOST

zstyle ':omz:update' mode auto # update automatically without asking
zstyle ':omz:update' frequency 13

# Oh My Zsh plugins
plugins=(git zsh-autosuggestions fzf sudo globalias zsh-syntax-highlighting)

# Exclude aliases from automatic expansion
GLOBALIAS_FILTER_VALUES=(ls)

# Load Config 
source $ZSH/oh-my-zsh.sh
for config (~/.zsh/*.zsh) source $config

eval "$(starship init zsh)"
eval "$(zoxide init zsh)"
eval "$(atuin init zsh)"

# Load local environment
[ -f "$HOME/.local/bin/env" ] && source "$HOME/.local/bin/env"
