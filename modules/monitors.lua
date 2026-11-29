-- See https://wiki.hypr.land/Configuring/Basics/Monitors/
-- This machine's own screens (a laptop panel at a fixed mode...) come from hosts/<hostname>/monitors.lua.
dofile(os.getenv("HOME") .. "/.config/hypr/host.lua").load("monitors")

-- Anything else plugged in: its own best mode, placed beside the others instead of on top of them.
hl.monitor({
    output   = "",
    mode     = "preferred",
    position = "auto",
    scale    = "auto",
})
