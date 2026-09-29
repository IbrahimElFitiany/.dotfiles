local colors_path = os.getenv("HOME") .. "/.config/hypr/colors.lua"
local ok, colors = pcall(dofile, colors_path)

local active_border = ok and colors.active_border or "rgba(159, 189, 148, 0.92)"
local inactive_border = ok and colors.inactive_border or "rgba(255, 213, 161, 0.26)"

hl.config({
    general = {
        gaps_in = 5,
        gaps_out = 8,
        border_size = 2,
        resize_on_border = true,
        allow_tearing = false,
        layout = "dwindle",
        ["col.active_border"] = active_border,
        ["col.inactive_border"] = inactive_border,
    },
})
