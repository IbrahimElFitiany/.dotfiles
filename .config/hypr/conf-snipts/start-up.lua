---@module 'hl'

hl.on("hyprland.start", function () 
    hl.exec_cmd("waybar & hyprpaper & swaync & nm-applet")
    hl.exec_cmd("/usr/libexec/xdg-desktop-portal-hyprland")
    hl.exec_cmd("/usr/libexec/xdg-desktop-portal")
    hl.exec_cmd("flatpak run com.spotify.Client") 
end)
