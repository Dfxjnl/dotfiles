# shellcheck shell=bash

# Make file commands verbose.
alias cp='cp -v'
alias mv='mv -v'
alias rm='rm -v'

# Display partitions space in human-readable format.
alias df='df -h'

# Prints disk usage in human-readable format.
alias du='du -h'

# Prints disk usage per directory, one level deep.
alias du1='du -h -d1'

# Creates directories recursively.
alias mkdir='mkdir -pv'

# Enable simple aliases to be sudo'ed.
alias sudo='sudo '

# Directory browsing.
alias la='ls -Ah'
alias ll='ls -Ahl'

# Prints each $PATH entry on a separate line.
alias path='echo -e ${PATH//:/\\n}'

alias wget='wget -c --hsts-file=$XDG_DATA_HOME/wget-hsts'

alias stow='stow -v'
