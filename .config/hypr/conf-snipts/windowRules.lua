-- vs code
hl.window_rule({
    match = { class = "code" },
    workspace = "1"
})

--terminal 
hl.window_rule({
    name = "terminal",
    match = { class = "kitty"},
    float = true,
    center = true,
    size = { 1172,631 },
})

--chrome
hl.window_rule({match = { initial_class = "chrome-personal" }, workspace = "2"})
hl.window_rule({match = { initial_class = "chrome-work" }, workspace = "6"})
hl.window_rule({
    match = { initial_title = "DevTools" },
    float = true,
    size = { 829, 570 },
    move = { "50",  "monitor_h - 610" }
})
hl.window_rule({
    match = { 
        title = "Untitled - Google Chrome"
    },
    float = true,
    size = { 829, 570 },
    center = true
})

-- picture in picture
hl.window_rule({
    name = "picture-in-picture",
    match = { title = "^[Pp]icture[- ]in[- ][Pp]icture$" },
    float = true,
    pin = true,
    size = { 429,270 },
    move = { "monitor_w - 449", "monitor_h - 290" },

})

-- Media viewers & image lookups (float & center)
hl.window_rule({
    name = "float image viewers",
    match = { class = "^(imv|feh|eog|org.gnome.Loupe|mpv)$"},
    float = true,
    center = true,
    size = { 900, 600 },
})

-- mockoon
hl.window_rule({
    match = { class = "com.mockoon.app" },
    workspace = "7"
})

-- general pop ups
hl.window_rule({
    name = "float pop up windows",
    match = {
        title = "^(Open Folder|Save File|Open File|Open Files|Select Directory)$",
    },
    float = true,
    center = true,
})

-- Pavucontrol
hl.window_rule({
    name = "pavucontrol popup",
    match = {
        class = "^(org\\.pulseaudio\\.pavucontrol)$",
    },
    float = true,
    center = true,
    size = { 800, 500 },
    pin = true,
})