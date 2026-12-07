----------------------
---- WINDOW RULES ----
----------------------

-- GENERAL --
hl.window_rule({
    name  = "suppress-maximize-events",
    match = {
        class = ".*"
    },
    suppress_event = "maximize",
})
hl.window_rule({
    name  = "fix-xwayland-drags",
    match = {
        class      = "^$",
        title      = "^$",
        xwayland   = true,
        float      = true,
        fullscreen = false,
        pin        = false,
    },
    no_focus = true,
})
hl.window_rule({
    name  = "move-hyprland-run",
    match = {
        class = "hyprland-run",
    },
    move  = "20 monitor_h-120",
    float = true,
})

-- SETTINGS --
hl.window_rule({
	name = "Wi-Fi",
	match = { class = "nm-connection-editor", },
	size = { 540, 600 },
	float = true,
})
hl.window_rule({
    name = "Bluetooth",
    match = { class = "floating-bluetui", title = "bluetui", },
    float = true,
})

-- KDE --
hl.window_rule({
    name = "Calculator",
    match = { class = "org.kde.kalk", },
    size = { 300, 450 },
    float = true,
})

-- THUNAR --
hl.window_rule({
    name = "Thunar Rename Dialog",
    match = { title = "^Rename.*", },
    float = true,
})
hl.window_rule({
    name = "Thunar File Operation Progress Dialog",
    match = { title = "File Operation Progress", },
    float = true,
})

-- FIREFOX --
hl.window_rule({
    name = "Downloads Library",
    match = { title = "Library", },
    size = { 600, 500 },
    float = true,
})
hl.window_rule({
	name = "PIP",
	match = { title = "Picture-in-Picture", },
	size = { 854, 480 },
	float = true,
})

-- PEAZIP --
hl.window_rule({
    name = "Peazip",
    match = { class = "peazip", },
    float = true,
})
hl.window_rule({
    name = "Peazip Analyze",
    match = { class = "pea", },
    float = true,
})

-- RUSTDESK --
hl.window_rule({
	name = "Rustdesk",
	match = { class = "rustdesk", },
	size = { 854, 480 },
	float = true,
})
hl.window_rule({
	name = "Willy - PC",
	match = { 
		title = "willy@iltrivella - Remote Desktop - RustDesk", 
	},
	maximize = on,
	fullscreen_state = 2,
})
hl.window_rule({
	name = "Willy - Laptop",
	match = { 
		title = "101162235@desktop-jruc46d - Remote Desktop - RustDesk", 
	},
	maximize = on,
	fullscreen_state = 2,
})

-- STEAM --
hl.window_rule({
    name = "Friend List",
    match = { class = "steam", title = "Friends List", },
    float = true,
})

-- LUCIEN --
hl.window_rule({
    name = "Lucien",
    match = { title = "Lucien - Iced", },
    border_size = 0,
    no_blur = true,
    no_shadow = true,
    no_glow = true,
})
