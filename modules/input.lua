hl.config({
    input = {
        kb_layout  = "us",
        kb_options = "caps:swapescape", -- Caps Lock as Escape

        follow_mouse = 1,

        sensitivity = 0, -- -1.0 - 1.0, 0 means no modification.

        touchpad = {
            natural_scroll = false,
        },
    },
})

hl.gesture({
    fingers = 3,
    direction = "horizontal",
    action = "workspace"
})
