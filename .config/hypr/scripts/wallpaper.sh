#!/bin/bash

DIR="$HOME/.config/Backgrounds" 

chosen=$(find "$DIR" -type f \( -iname "*.jpg" -o -iname "*.png" -o -iname "*.jpeg" \) \
| while read -r img; do
    printf "%s\x00icon\x1f%s\n" "$img" "$img"
  done | rofi -dmenu -i -p " " -theme-str '
listview {columns: 4; lines: 3; background: rgba(0,0,0,0);}
element-text {foreground: rgba(0,0,0,0); size: 0px;}
element-icon {size: 200px; background: rgba(0,0,0,0);}
')

[ -z "$chosen" ] && exit

hyprctl hyprpaper preload "$chosen"
hyprctl hyprpaper wallpaper ",$chosen"
