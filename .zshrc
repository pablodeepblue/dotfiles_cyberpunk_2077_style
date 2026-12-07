# History
HISTFILE=~/.zsh_history
HISTSIZE=10000
SAVEHIST=10000

setopt HIST_IGNORE_DUPS
setopt HIST_IGNORE_SPACE
setopt SHARE_HISTORY
setopt APPEND_HISTORY
setopt CORRECT

# Completion
autoload -Uz compinit
compinit

# Aliases
alias ls='ls --color=auto'
alias ll='ls -lh --color=auto'
alias la='ls -lah --color=auto'
alias grep='grep --color=auto'
alias diff='diff --color=auto'
alias ip='ip -color=auto'

# Editor
export EDITOR=nano
export VISUAL=nano

# Keybindings
bindkey -e

# Prompt

setopt PROMPT_SUBST
PROMPT='%F{203}%n%f%F{252}@%f%F{205}%m%f %F{135}%~%f %F{51}❯%f '
