#!/usr/bin/env bash

WALLPAPER="$1"

# Check if an image path was provided
if [ -z "$WALLPAPER" ]; then
    echo "Usage: ./changeTheme.sh /path/to/image.jpg"
    exit 1
fi

# 1. Start daemon only if it isn't running already
if ! pgrep -x "awww-daemon" > /dev/null; then
    awww-daemon &
    sleep 0.5
fi

# 2. Transition wallpaper smoothly
awww img "$WALLPAPER" \
    --transition-type outer \
    --transition-pos top-right \
    --transition-step 90 \
    --transition-fps 60

# 3. Generate colors from the wallpaper with Matugen (forces dark mode)
matugen image "$WALLPAPER" -m dark