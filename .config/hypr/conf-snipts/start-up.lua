---@module 'hl'

hl.config({
    ["exec-once"] = {
        "waybar & hyprpaper & swaync & nm-applet",
        "spotify && hyprctl dispatch movetoworkspacesilent",
    }
})

hl.on("hyprland.start", function () 
    hl.exec_cmd("waybar & hyprpaper & swaync & nm-applet")
    hl.exec_cmd("flatpak run com.spotify.Client") 
    hl.exec_cmd("spotify && hyprctl dispatch movetoworkspacesilent")
end)
