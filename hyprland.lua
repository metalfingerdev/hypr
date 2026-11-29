-- Hyprland's config, loaded by what is on disk: drop a .lua file in and it runs, no list to edit. Every
-- file runs on its own (locals don't carry over), in path order, and one that fails shows a notification
-- and is skipped. A file or folder starting with `_` is skipped.
--
--   modules/          generic, for everyone: binds, env, input, look, monitors, plugins, rules, and any
--                     file or subfolder you add (modules/rules/games.lua)
--   hosts/<hostname>/ this machine's own, after all of modules/, so it can override any setting
--                     (hostname from /etc/hostname). No folder is fine
--   ~/.config/island/hyprland.lua   the island's, last (below)
local base = os.getenv("HOME") .. "/.config/hypr/"

-- The programs this config starts (packages.txt), linked here by whoever deploys it with Nix. Last on PATH,
-- so they only fill gaps, and before any module, so binds.lua's installed() sees them. Missing is fine.
local runtime, path = os.getenv("HOME") .. "/.local/lib/hyprland/runtime/bin", os.getenv("PATH") or ""
if not (":" .. path .. ":"):find(":" .. runtime .. ":", 1, true) then hl.env("PATH", path .. ":" .. runtime) end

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

local f = io.open("/etc/hostname")
local hostname = f and f:read("l") or ""
if f then f:close() end
if hostname ~= "" then load_tree(base .. "hosts/" .. hostname) end

-- The island's glass and window settings, written by its Settings (quickshell's Glass.qml). Last, so they win
-- over look.lua and plugins.lua; hyprglass only takes presets while the config loads, so the island writes
-- this file and reloads. A missing or broken file leaves the config as it is.
pcall(dofile, os.getenv("HOME") .. "/.config/island/hyprland.lua")
