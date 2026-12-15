ZSH_CONFIG_DIR="$HOME/.config/zsh"

if [[ -d "$ZSH_CONFIG_DIR" ]]; then
  for conf in "$ZSH_CONFIG_DIR"/*.zsh(N); do
    source "$conf"
  done
fi