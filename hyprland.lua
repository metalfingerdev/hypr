-- Hyprland's config, one topic per file in modules/. They run in this order, and a file that fails
-- shows a notification and is skipped, so one bad file doesn't take the rest down.
--
--   binds      programs and keybindings
--   env        environment variables
--   input      keyboard, mouse, touchpad, gestures
--   look       gaps, borders, glass, animations
--   monitors   screens; a machine with its own rule has hosts/<hostname>.lua (hostname from /etc/hostname)
--   plugins    window rotation, liquid glass
--   rules      window and workspace rules
local dir = os.getenv("HOME") .. "/.config/hypr/modules/"

for _, name in ipairs({ "binds", "env", "input", "look", "monitors", "plugins", "rules" }) do
    local ok, err = pcall(dofile, dir .. name .. ".lua")
    if not ok then
        hl.notification.create({ text = name .. ".lua\n" .. tostring(err), timeout = 8000, icon = "warning" })
    end
end

-- The island's glass and window settings, written by its Settings (quickshell's Glass.qml). Last, so they win
-- over look.lua and plugins.lua; hyprglass only takes presets while the config loads, so the island writes
-- this file and reloads. A missing or broken file leaves the config as it is.
pcall(dofile, os.getenv("HOME") .. "/.config/island/hyprland.lua")
