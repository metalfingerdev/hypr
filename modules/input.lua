hl.config({
    input = {
        kb_layout  = "us",

        follow_mouse = 1,

        sensitivity = 0, -- -1.0 - 1.0, 0 means no modification.

        touchpad = {
            natural_scroll = false,
        },
    },
})

-- This machine's keyboard (another layout, Caps as Escape...) from hosts/<hostname>/input.lua;
-- hl.config merges key by key, so it only needs what differs.
dofile(os.getenv("HOME") .. "/.config/hypr/host.lua").load("input")

hl.gesture({
    fingers = 3,
    direction = "horizontal",
    action = "workspace"
})
