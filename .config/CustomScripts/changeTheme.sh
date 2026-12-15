#!/usr/bin/env bash

WALLPAPER="$1"

if [ -z "$WALLPAPER" ]; then
    echo "Usage: ./changeTheme.sh /path/to/image.jpg"
    exit 1
fi

WALLPAPER="$(realpath "$WALLPAPER")"

# 1. Persist wallpaper for reboots (hyprpaper 0.8+ config format)
cat <<EOF > ~/.config/hypr/hyprpaper.conf
wallpaper {
    monitor =
    path = $WALLPAPER
    fit_mode = cover
}
splash = false
EOF

# 2. Apply now
if ! pgrep -x "hyprpaper" > /dev/null; then
    hyprpaper &
    sleep 0.5
else
    hyprctl hyprpaper wallpaper ",$WALLPAPER"
fi

# 3. Generate colors with Matugen
matugen image "$WALLPAPER" -m dark 