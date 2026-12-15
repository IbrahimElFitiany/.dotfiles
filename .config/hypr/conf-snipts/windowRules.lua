-- vs code
hl.window_rule({
    match = { class = "code" },
    workspace = "1"
})

-- MUSIC scratchpad Window Rules --
hl.window_rule({
    name = "music-pad",
    match = { initial_title = "^(spotify|Spotify|Lollypop)$" },
    workspace = "special:music silent",
})

-- NOTES scratchpad Window Rules --
hl.window_rule({
    name = "notes-pad",
    match = { class = "^(com.vixalien.sticky|md.obsidian.Obsidian)$" },
    workspace = "special:notes silent",
})
hl.window_rule({
    name = "sticky-top-right",
    match = { class = "^com\\.vixalien\\.sticky$" },
    float = true,
    size = { 360,518 },
    move = { "monitor_w - window_w + 2", "62" },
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
        title = "^(Open Folder|Save File|All Files|Open File|Open Files|Select Directory|Rename.*)$",
    },
    float = true,
    center = true,
})


-- open files 
hl.window_rule({
    name = "float pop up Open File(s)",
    match = {
        title = "^(Open File|Open Files)$",
    },
    float = true,
    size = {1019,716},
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


-- file roller 

hl.window_rule({
    name = "File Roller popup",
    match = {
        initial_title = "File Roller",
    },
    float = true,
    center = true,
    size = {  765,503 },
    pin = true,
})