---------------
---- INPUT ----
---------------

hl.config({
    input = {
        kb_layout = "it",
        kb_variant = "",
        kb_model = "pc105",
        kb_options = "terminate:ctrl_alt_bksp",
        kb_rules = "",

	    repeat_rate = 60,
	    repeat_delay = 600,

        follow_mouse  = 1,
	    accel_profile = "flat",
        sensitivity = 0,

        touchpad = {
            natural_scroll = true,
        },
    },
})

hl.gesture({
    fingers = 3,
    direction = "horizontal",
    action = "workspace"
})

hl.device({
    name = "epic-mouse-v1",
    sensitivity = -0.5,
})

hl.device({
    name = "wacom-intuos-s-pen",
    output = "HDMI-A-1"
})
