-- See https://wiki.hypr.land/Configuring/Basics/Monitors/
-- A machine with a rule of its own (a fixed mode...) has it in hosts/<hostname>/monitors.lua, which loads
-- after this file: Hyprland takes a rule named for an output over the catch-all below.

-- Every screen without a rule of its own: its own best mode, placed beside the others instead of on top of them.
hl.monitor({
    output   = "",
    mode     = "highrr",       -- the highest refresh rate: a 144 Hz panel isn't left at its 60 Hz default
    position = "auto",
    scale    = "auto",
})
