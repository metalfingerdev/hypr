-- Hyprland's config, loaded by what is on disk: drop a .lua file in and it runs, no list to edit. Every
-- file runs on its own (locals don't carry over), in path order, and one that fails shows a notification
-- and is skipped. A file or folder starting with `_` is skipped.
--
--   modules/          generic, for everyone: binds, env, input, look, monitors, plugins, rules, and any
--                     file or subfolder you add (modules/rules/games.lua)
--   hosts/<hostname>/ this machine's own, after all of modules/, so it can override any setting
--                     (hostname from /etc/hostname). No folder is fine
--   ~/.config/island/hyprland.lua   the island's, last (below)
-- wherever Hyprland found this file: ~/.config/hypr, or /etc/xdg/hypr as nixos-dotfiles deploys it
local base = debug.getinfo(1, "S").source:match("^@(.*/)") or (os.getenv("HOME") .. "/.config/hypr/")

local function warn(text)
    hl.notification.create({ text = text, timeout = 8000, icon = "warning" })
end

local function load_tree(dir)
    local p = io.popen('find -L "' .. dir .. '" -type f -name "*.lua" -not -path "*/_*" 2>/dev/null | sort')
    if not p then return warn("could not list " .. dir) end
    for path in p:lines() do
        local ok, err = pcall(dofile, path)
        if not ok then warn(path:sub(#base + 1) .. "\n" .. tostring(err)) end
    end
    p:close()
end

load_tree(base .. "modules")

-- The theme's colours over look.lua's own (nixos-dotfiles' `theme` keeps this file, ~/.local/state/theme/
-- hyprland.lua, and reloads Hyprland when it changes). Before the host's files and the island's, which win.
pcall(dofile, (os.getenv("XDG_STATE_HOME") or (os.getenv("HOME") .. "/.local/state")) .. "/theme/hyprland.lua")

local f = io.open("/etc/hostname")
local hostname = f and f:read("l") or ""
if f then f:close() end
if hostname ~= "" then load_tree(base .. "hosts/" .. hostname) end

-- The island's glass and window settings, written by its Settings (quickshell's Glass.qml). Last, so they win
-- over look.lua and plugins.lua; hyprglass only takes presets while the config loads, so the island writes
-- this file and reloads. A missing or broken file leaves the config as it is.
pcall(dofile, os.getenv("HOME") .. "/.config/island/hyprland.lua")
