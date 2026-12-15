local terminal = "kitty"
local fileManager = "thunar"
local menu = "rofi -show drun -theme ~/.config/rofi/themes/nordish.rasi"
local browser = "google-chrome-stable"
local notes = "flatpak run md.obsidian.Obsidian"
local mainMod = "SUPER"
local IDE = "code"

-- Application Launches
hl.bind(mainMod .. " + Q", hl.dsp.exec_cmd(terminal))
hl.bind(mainMod .. " + E", hl.dsp.exec_cmd(fileManager))
hl.bind(mainMod .. " + G", hl.dsp.exec_cmd(menu))
hl.bind(mainMod .. " + O", hl.dsp.exec_cmd(notes))
hl.bind(mainMod .. " + SHIFT + V", hl.dsp.exec_cmd(IDE))

-- Window Management
hl.bind(mainMod .. " + C", hl.dsp.window.close())
hl.bind(mainMod .. " + V", hl.dsp.window.float())
hl.bind(mainMod .. " + F", hl.dsp.window.fullscreen())
hl.bind(mainMod .. " + t", hl.dsp.layout("togglesplit"))

-- Navigation between windows
local directions = { h = "left", l = "right", k = "up", j = "down" }
for key, dir in pairs(directions) do
  hl.bind(mainMod .. " + " .. key, hl.dsp.focus({ direction = dir }))
end

-- chrome 
hl.bind(mainMod .. " + B", hl.dsp.exec_cmd(browser .. ' --user-data-dir="$HOME/.config/chrome-personal" --class="chrome-personal"'))
hl.bind(mainMod .. " + SHIFT + B", hl.dsp.exec_cmd(browser .. ' --user-data-dir="$HOME/.config/chrome-work" --class="chrome-work"'))

-- Screenshots
hl.bind("PRINT", hl.dsp.exec_cmd("hyprshot --clipboard-only --freeze -m output"))
hl.bind("SHIFT + PRINT", hl.dsp.exec_cmd("hyprshot --clipboard-only --freeze -m region"))


-- Workspace Management (1-9, 0 -> 10)
for i = 1, 10 do
  local key = tostring(i % 10)
  -- Focus workspace
  hl.bind(mainMod .. " + " .. key, hl.dsp.focus({ workspace = i }))
  -- Move active window to workspace
  hl.bind(mainMod .. " + SHIFT + " .. key, hl.dsp.window.move({ workspace = i }))
end

-- Scratch pads --

hl.bind(mainMod .. " + s", hl.dsp.workspace.toggle_special("music"))
hl.bind(mainMod .. " + SHIFT + s", hl.dsp.window.move({ workspace = "special:music" }))

hl.bind(mainMod .. " + n", hl.dsp.workspace.toggle_special("notes"))
hl.bind(mainMod .. " + SHIFT + n", hl.dsp.window.move({ workspace = "special:notes" }))

-- Mouse Binds
hl.bind(mainMod .. " + mouse:272", hl.dsp.window.drag(), { mouse = true })
hl.bind(mainMod .. " + mouse:273", hl.dsp.window.resize(), { mouse = true })

-- Hardware / Media Keys
local media_keys = {
  XF86AudioRaiseVolume = "wpctl set-volume -l 1 @DEFAULT_AUDIO_SINK@ 5%+",
  XF86AudioLowerVolume = "wpctl set-volume @DEFAULT_AUDIO_SINK@ 5%-",
  XF86AudioMute        = "wpctl set-mute @DEFAULT_AUDIO_SINK@ toggle",
  XF86AudioMicMute     = "wpctl set-mute @DEFAULT_AUDIO_SOURCE@ toggle",
  XF86MonBrightnessUp  = "brightnessctl -e4 -n2 set 5%+",
  XF86MonBrightnessDown= "brightnessctl -e4 -n2 set 5%-",
  XF86AudioNext        = "playerctl next",
  XF86AudioPause       = "playerctl play-pause",
  XF86AudioPlay        = "playerctl play-pause",
  XF86AudioPrev        = "playerctl previous",
}
for key, cmd in pairs(media_keys) do
  hl.bind(key, hl.dsp.exec_cmd(cmd), { locked = true })
end
