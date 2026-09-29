---@module 'hl'

require("conf-snipts.monitor")
require("conf-snipts.binds")
require("conf-snipts.start-up")
require("conf-snipts.general")
require("conf-snipts.decoration")
require("conf-snipts.animation")
require("conf-snipts.input")
require("conf-snipts.windowRules")
require("conf-snipts.workspaces")

hl.config({

    env = {
        "XCURSOR_SIZE,24",
        "HYPRCURSOR_SIZE,24",
    },

    dwindle = {
        preserve_split = true,
    },

    master = {
        new_status = "master",
    },

    misc = {
        force_default_wallpaper = 0,
        disable_splash_rendering = true,
        disable_hyprland_logo = true
    },

    gesture = {
        { 3, "horizontal", "workspace" },
    },

    device = {
        {
            name = "epic-mouse-v1",
            sensitivity = -1,
        },
    },

})