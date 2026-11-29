-- This machine's own settings: hosts/<hostname>/<name>.lua, where the name is /etc/hostname
-- (networking.hostName). Loaded with dofile, like session.lua. A machine with no folder here, or no
-- such file in it, keeps the defaults of the module that asks.
local M = {}

local f = io.open("/etc/hostname")
M.name = f and f:read("l") or ""
if f then f:close() end

function M.load(name)
    local path = os.getenv("HOME") .. "/.config/hypr/hosts/" .. M.name .. "/" .. name .. ".lua"
    local file = io.open(path)
    if file then file:close(); pcall(dofile, path) end
end

return M
