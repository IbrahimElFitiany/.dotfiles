#
# ~/.bashrc
#

# If not running interactively, don't do anything
[[ $- != *i* ]] && return

alias ls='ls --color=auto'
alias grep='grep --color=auto'
alias prog='cd /mnt/main-disk/TheUnknown/Programming'
alias config='cd ~/.config'

PS1='[\u@\h \W]\$ '
eval "$(starship init bash)"
fastfetch

export TERMINAL=kitty
