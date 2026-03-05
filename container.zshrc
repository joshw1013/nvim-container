# ~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~
# DEV CONTAINER ZSH CONFIG
# ~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~

# Basic Prompt (distinguishable from your host)
PROMPT='%F{cyan}[CONTAINER]%f %F{blue}%~%f %# '

# Basic History
HISTFILE=~/.zsh_history
HISTSIZE=5000
SAVEHIST=5000
setopt APPEND_HISTORY
setopt SHARE_HISTORY

# Keybindings (Standard hjkl/arrow support)
bindkey -e

# Useful Aliases
alias l='ls -lah --color=auto'
alias ai='claude'
alias ..='cd ..'

# Ensure node binaries are in path for Claude
export PATH=$PATH:$(npm config get prefix)/bin

# Syntax Highlighting (if you want to keep it simple, skip plugins)
autoload -Uz compinit && compinit
