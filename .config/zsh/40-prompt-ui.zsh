# fastfetch only for terminal
if [[ "$TERM_PROGRAM" != "vscode" && -z "$INTELLIJ_ENVIRONMENT_READER" ]]; then
    fastfetch
fi

# starship
eval "$(starship init zsh)"