# Lines configured by zsh-newuser-install
HISTFILE=~/.histfile
HISTSIZE=1000
SAVEHIST=1000
bindkey -v

# End of lines configured by zsh-newuser-install
# The following lines were added by compinstall
zstyle :compinstall filename '/home/Ibrahim/.zshrc'

autoload -Uz compinit
compinit
# End of lines added by compinstall


if [[ "$TERM_PROGRAM" != "vscode" && -z "$INTELLIJ_ENVIRONMENT_READER" ]]; then
    fastfetch
fi

eval "$(starship init zsh)"
source /usr/share/zsh-syntax-highlighting/zsh-syntax-highlighting.zsh

alias prog="cd /mnt/hdd/TheUnknown/Programming"

export PATH=$PATH:/home/Ibrahim/.spicetify

# Created by `pipx` on 2026-09-29 06:27:55
export PATH="$PATH:/home/Ibrahim/.local/bin"
alias config='/usr/bin/git --git-dir=$HOME/.gitDotfiles/ --work-tree=$HOME'
