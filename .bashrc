# ~/.bashrc

# Only run in interactive shells
[[ $- != *i* ]] && return

# Shared by bash and zsh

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

# zsh stops here; everything below is bash only
[ -n "$BASH_VERSION" ] || return 0

# History
HISTFILE=~/.bash_history
HISTSIZE=10000
HISTFILESIZE=10000
HISTCONTROL=ignoreboth      # ignore consecutive duplicates and lines starting with a space
shopt -s histappend         # append to the history file instead of overwriting it

# Share history between open shells (syncs at each prompt)
PROMPT_COMMAND="history -a; history -n${PROMPT_COMMAND:+; $PROMPT_COMMAND}"

# Spelling correction (directory names only)
shopt -s cdspell
shopt -s dirspell

# Completion
if ! shopt -oq posix; then
    if [[ -r /usr/share/bash-completion/bash_completion ]]; then
        . /usr/share/bash-completion/bash_completion
    elif [[ -r /etc/bash_completion ]]; then
        . /etc/bash_completion
    fi
fi

# Keybindings
set -o emacs

# Prompt: user@host dir ❯
PS1='\[\e[38;5;203m\]\u\[\e[38;5;252m\]@\[\e[38;5;205m\]\h\[\e[0m\] \[\e[38;5;135m\]\w\[\e[0m\] \[\e[38;5;51m\]❯\[\e[0m\] '