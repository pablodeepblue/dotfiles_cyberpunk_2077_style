# ~/.zshrc

# Shared aliases and editor settings
[[ -r ~/.bashrc ]] && source ~/.bashrc

# History
HISTFILE=~/.zsh_history
HISTSIZE=10000
SAVEHIST=10000

setopt HIST_IGNORE_DUPS
setopt HIST_IGNORE_SPACE
setopt SHARE_HISTORY
setopt CORRECT

# Completion
autoload -Uz compinit
compinit

# Keybindings
bindkey -e

# Prompt
setopt PROMPT_SUBST
PROMPT='%F{203}%n%f%F{252}@%f%F{205}%m%f %F{135}%~%f %F{51}❯%f '
