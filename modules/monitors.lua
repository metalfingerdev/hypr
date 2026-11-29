-- See https://wiki.hypr.land/Configuring/Basics/Monitors/
-- A machine with a rule of its own (a fixed mode...) has it in hosts/<hostname>.lua, loaded before the
-- catch-all below. No such file is fine.
local f = io.open("/etc/hostname")
local hostname = f and f:read("l") or ""
if f then f:close() end
pcall(dofile, os.getenv("HOME") .. "/.config/hypr/hosts/" .. hostname .. ".lua")

-- Every screen without a rule above: its own best mode, placed beside the others instead of on top of them.
hl.monitor({
    output   = "",
    mode     = "highrr",       -- the highest refresh rate: a 144 Hz panel isn't left at its 60 Hz default
    position = "auto",
    scale    = "auto",
})
