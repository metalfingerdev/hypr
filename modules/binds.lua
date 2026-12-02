local terminal    = "kitty"
local fileManager = "yazi"
local menu        = "quickshell ipc call island open launcher"
local lock        = "quickshell ipc call lock screen"
local browser     = "firefox"
local fastfetch   = "fastfetch"

-- Whether a program is on PATH. Not os.execute("command -v ..."): Hyprland reaps its children itself, so
-- os.execute never gets the exit status back (nil, "No child processes") and would always say no.
local function installed(cmd)
    for dir in (os.getenv("PATH") or ""):gmatch("[^:]+") do
        local f = io.open(dir .. "/" .. cmd)
        if f then f:close(); return true end
    end
    return false
end



-- Every bind is listed in nixos-dotfiles docs/desktop.md. Syntax: wiki.hypr.land/Configuring/Basics/Binds
local mainMod = "SUPER"

hl.bind(mainMod .. " + Q",                hl.dsp.window.close())
hl.bind(mainMod .. " + SHIFT + Q",        hl.dsp.window.close({ force = true }))
hl.bind(mainMod .. " + SHIFT + CTRL + Q", hl.dsp.exec_cmd("uwsm stop"))
hl.bind(mainMod .. " + SHIFT + SPACE",    hl.dsp.window.float({ action = "toggle" }))
hl.bind(mainMod .. " + CTRL + SPACE",     hl.dsp.window.pseudo())
hl.bind(mainMod .. " + ALT + SPACE",      hl.dsp.layout("togglesplit"))
hl.bind(mainMod .. " + F",                hl.dsp.window.fullscreen())
-- Bound twice on purpose: Super+A pins the window and also toggles the island peek (below), which
-- holds the view on screen while auto-hide is on.
hl.bind(mainMod .. " + A",                hl.dsp.window.pin())
-- Works while locked too: if the lock screen died, this brings a new one.
hl.bind(mainMod .. " + Z",                hl.dsp.exec_cmd(lock), { locked = true })
hl.bind(mainMod .. " + R",                hl.dsp.exec_cmd("hyprctl reload; systemctl --user restart awww quickshell"))

-- Quickshell island
hl.bind(mainMod .. " + A",                hl.dsp.exec_cmd("quickshell ipc call island togglePeek"))
hl.bind(mainMod .. " + SHIFT + A",        hl.dsp.exec_cmd("quickshell ipc call island toggleAutohide"))
hl.bind(mainMod .. " + ALT + A",          hl.dsp.exec_cmd("quickshell ipc call island open tabs"))
hl.bind(mainMod .. " + CTRL + A",         hl.dsp.exec_cmd("quickshell ipc call island open expanded"))

hl.bind(mainMod .. " + B",                hl.dsp.exec_cmd("quickshell ipc call island open bluetooth"))
hl.bind(mainMod .. " + Y",                hl.dsp.exec_cmd("quickshell ipc call island open network"))
hl.bind(mainMod .. " + N",                hl.dsp.exec_cmd("quickshell ipc call island open notifications"))
hl.bind(mainMod .. " + V",                hl.dsp.exec_cmd("quickshell ipc call island open mixer"))      -- every app's volume

-- Held as Alt+Tab is (Quickshell's Held.qml): the first press opens the view, the key again with
-- Super still down moves on (with Shift: back), letting go of Super picks the one reached.
hl.bind(mainMod .. " + TAB",              hl.dsp.exec_cmd("quickshell ipc call island cycle workspaces 1"))
hl.bind(mainMod .. " + SHIFT + TAB",      hl.dsp.exec_cmd("quickshell ipc call island cycle workspaces -1"))
hl.bind(mainMod .. " + P",                hl.dsp.exec_cmd("quickshell ipc call island cycle wallpapers 1"))
hl.bind(mainMod .. " + SHIFT + P",        hl.dsp.exec_cmd("quickshell ipc call island cycle wallpapers -1"))
hl.bind(mainMod .. " + SHIFT + V",        hl.dsp.exec_cmd("quickshell ipc call island cycle clipboard 1"))  -- the clipboard history
hl.bind(mainMod .. " + period",           hl.dsp.exec_cmd("quickshell ipc call island launch emoji"))      -- emoji, symbols, kaomoji
-- only where nixos-dotfiles' agent bundle installed the agent
if installed("nilo-agent") then
    hl.bind(mainMod .. " + slash",            hl.dsp.exec_cmd("quickshell ipc call island open agent"))        -- ask the local model
end
-- Super down and up, which those need: a global shortcut both ways, letting every other bind through.
for _, sym in ipairs({ "Super_L", "Super_R" }) do
    hl.bind(sym, hl.dsp.global("quickshell:island-super"),
        { ignore_mods = true, transparent = true, non_consuming = true, dont_inhibit = true, locked = true })
end
hl.bind(mainMod .. " + G",                hl.dsp.exec_cmd("quickshell ipc call island open dashboard"))
hl.bind(mainMod .. " + I",                hl.dsp.exec_cmd("quickshell ipc call island open settings"))
hl.bind(mainMod .. " + M",                hl.dsp.exec_cmd("quickshell ipc call island open media"))
hl.bind(mainMod .. " + U",                hl.dsp.exec_cmd("quickshell ipc call island open battery"))
hl.bind(mainMod .. " + T",                hl.dsp.exec_cmd("quickshell ipc call island open theme"))
hl.bind(mainMod .. " + C",                hl.dsp.exec_cmd("quickshell ipc call island open clock"))
hl.bind(mainMod .. " + X",                hl.dsp.exec_cmd("quickshell ipc call island open power"))
-- Views that had no key. Shift or Ctrl only pairs views that are really related (calendar/agenda,
-- theme/colours, cycle/browse); an unrelated one gets its own letter.
hl.bind(mainMod .. " + S",                hl.dsp.exec_cmd("quickshell ipc call island open system"))      -- processor, memory, temperature, disk
hl.bind(mainMod .. " + O",                hl.dsp.exec_cmd("quickshell ipc call island open weather"))     -- outside; not a W variant, W is the browser
hl.bind(mainMod .. " + SHIFT + C",        hl.dsp.exec_cmd("quickshell ipc call island open agenda"))      -- C is the calendar
hl.bind(mainMod .. " + CTRL + N",         hl.dsp.exec_cmd("quickshell ipc call island open activity"))    -- N is notifications: what's running
hl.bind(mainMod .. " + SHIFT + T",        hl.dsp.exec_cmd("quickshell ipc call island open colours"))     -- T is the theme
hl.bind(mainMod .. " + CTRL + P",         hl.dsp.exec_cmd("quickshell ipc call island open wallpapers"))  -- P cycles them, this picks
hl.bind(mainMod .. " + CTRL + V",         hl.dsp.exec_cmd("quickshell ipc call island open clipboard"))   -- Shift+V cycles, this browses
hl.bind(mainMod .. " + CTRL + D",         hl.dsp.exec_cmd("quickshell ipc call island launch files"))     -- D is the launcher
hl.bind(mainMod .. " + SHIFT + D",        hl.dsp.exec_cmd("quickshell ipc call island launch actions"))
-- The rest of the views, each beside the one it is reached from (the island's own buttons lead there too).
hl.bind(mainMod .. " + SHIFT + G",        hl.dsp.exec_cmd("quickshell ipc call island editControls"))     -- G is the Control Centre, in Edit
hl.bind(mainMod .. " + ALT + G",          hl.dsp.exec_cmd("quickshell ipc call island open tray"))        -- background apps: a tile of the Control Centre
hl.bind(mainMod .. " + ALT + C",          hl.dsp.exec_cmd("quickshell ipc call island open tasks"))       -- C is the calendar: what's to do
hl.bind(mainMod .. " + SHIFT + S",        hl.dsp.exec_cmd("quickshell ipc call island open generations")) -- S is the system: NixOS, its generations
hl.bind(mainMod .. " + ALT + D",          hl.dsp.exec_cmd("quickshell ipc call island open dock"))        -- D is the launcher: the pinned apps
hl.bind(mainMod .. " + SHIFT + U",        hl.dsp.exec_cmd("quickshell ipc call island pickColour"))       -- a colour from the screen, copied (U is the battery)
hl.bind(mainMod .. " + SHIFT + slash",    hl.dsp.exec_cmd("quickshell ipc call island open shortcuts"))   -- these binds, as a list (views/Shortcuts.qml: keep it in step by hand)
hl.bind(mainMod .. " + SHIFT + I",        hl.dsp.exec_cmd("quickshell ipc call island open advanced"))    -- I is Settings: every setting

hl.bind(mainMod .. " + SPACE", function()
    local win = hl.get_active_window()
    if not win then return end -- nothing focused (e.g. empty workspace)
    hl.dispatch(hl.dsp.window.cycle_next({
        floating = not win.floating
    }))
end, { description = "Switch focus between tiled and floating windows" })

hl.bind(mainMod .. " + SHIFT + Return",   hl.dsp.exec_cmd(terminal .. " --hold -e " .. fastfetch))
-- A quick terminal: floating and centred at 1080x720, not tiled. The rules only touch this launch.
hl.bind(mainMod .. " + Return",           hl.dsp.exec_cmd(terminal, { float = true, size = "1080 720", center = true }))
-- The coding agent (crush, talking to the local Ollama), in the same kind of floating terminal
-- Only where the agents are installed (nixos-dotfiles' agent bundle): elsewhere the key does nothing.
if installed("crush") then
    hl.bind(mainMod .. " + ALT + Return",     hl.dsp.exec_cmd(terminal .. " -e crush", { float = true, size = "1080 720", center = true }))
end
hl.bind(mainMod .. " + E",                hl.dsp.exec_cmd(terminal .. " -e " .. fileManager))
hl.bind(mainMod .. " + D",                hl.dsp.exec_cmd(menu))
hl.bind(mainMod .. " + W",                hl.dsp.exec_cmd(browser))

-- Screenshots
hl.bind("PRINT",                          hl.dsp.exec_cmd("grimblast --notify copy area"),   { locked = true })
hl.bind(mainMod .. " + PRINT",            hl.dsp.exec_cmd("grimblast --notify copy screen"), { locked = true })
hl.bind(mainMod .. " + SHIFT + PRINT",     hl.dsp.exec_cmd("mkdir -p ~/Pictures/Screenshots && grimblast --notify save area ~/Pictures/Screenshots/$(date +%s).png"), { locked = true })

-- Focus and move windows. move rather than swap: swap only trades places with a neighbour,
-- so it does nothing at a layout edge and can never restack windows.
local directions = {
    Left = "left", Right = "right", Up = "up", Down = "down",
    H    = "left", L     = "right", K  = "up", J    = "down",
}
for key, direction in pairs(directions) do
    hl.bind(mainMod .. " + " .. key,         hl.dsp.focus({ direction = direction }))
    hl.bind(mainMod .. " + SHIFT + " .. key, hl.dsp.window.move({ direction = direction }))
end

-- Switch/move workspaces with mainMod + [0-9]
for i = 1, 10 do
  local key = tostring(i % 10)  -- 10 → "0", 1-9 → "1"-"9"
  hl.bind(mainMod .. " +" .. key,         hl.dsp.focus({ workspace = tostring(i) }))
  hl.bind(mainMod .. " + SHIFT +" .. key,   hl.dsp.window.move({ workspace = tostring(i) }))
end

-- Neighbouring workspaces and back-and-forth, as in sway/i3. The brackets sit where h/l's
-- outer neighbours are: [ is back, ] is forward; with Shift the window goes along.
hl.bind(mainMod .. " + bracketleft",         hl.dsp.focus({ workspace = "e-1" }))
hl.bind(mainMod .. " + bracketright",        hl.dsp.focus({ workspace = "e+1" }))
hl.bind(mainMod .. " + SHIFT + bracketleft", hl.dsp.window.move({ workspace = "e-1" }))
hl.bind(mainMod .. " + SHIFT + bracketright",hl.dsp.window.move({ workspace = "e+1" }))
hl.bind(mainMod .. " + grave",               hl.dsp.focus({ workspace = "previous" }))   -- the last workspace, back and forth

-- ─── Window Resize and Move (hold to repeat): Super+Alt resizes, Super+Ctrl moves, by 30 px ───
-- Arrows first, then h/j/k/l (the same four directions, as for focus above).
local nudges = {
    { "Left", -30, 0 }, { "Right", 30, 0 }, { "Up", 0, -30 }, { "Down", 0, 30 },
    { "H",    -30, 0 }, { "L",     30, 0 }, { "K",  0, -30 }, { "J",    0, 30 },
}
for _, g in ipairs({ { "ALT", hl.dsp.window.resize }, { "CTRL", hl.dsp.window.move } }) do
    for _, n in ipairs(nudges) do
        hl.bind(mainMod .. " + " .. g[1] .. " + " .. n[1], g[2]({ x = n[2], y = n[3], relative = true }), { repeating = true })
    end
end

-- Special workspace (scratchpad)
-- Escape: the Caps Lock key too (input.lua swaps them: caps:swapescape)
hl.bind(mainMod .. " + Escape",         hl.dsp.workspace.toggle_special("magic"))
-- follow = false: the window goes to the scratchpad, you stay where you are (the scratchpad stays shut)
hl.bind(mainMod .. " + SHIFT + Escape", hl.dsp.window.move({ workspace = "special:magic", follow = false }))
-- The island: everything it has open closes and it goes back to rest (a toast's popups too), and the
-- toast's own action goes to the app that sent it.
hl.bind(mainMod .. " + CTRL + Escape",  hl.dsp.exec_cmd("quickshell ipc call island home"))
hl.bind(mainMod .. " + CTRL + Return",  hl.dsp.exec_cmd("quickshell ipc call notifications action"))
-- Popups never take keyboard focus, so they are closed from here: the top one, all of them, or the last
-- one closed brought back. Closed ones stay in the center (Super+N).
hl.bind(mainMod .. " + CTRL + BackSpace",          hl.dsp.exec_cmd("quickshell ipc call notifications close"))
hl.bind(mainMod .. " + CTRL + SHIFT + BackSpace",  hl.dsp.exec_cmd("quickshell ipc call notifications closeAll"))
hl.bind(mainMod .. " + CTRL + SHIFT + N",          hl.dsp.exec_cmd("quickshell ipc call notifications pop"))

-- Scroll through existing workspaces with mainMod + scroll
hl.bind(mainMod .. " + mouse_down", hl.dsp.focus({ workspace = "e+1" }))
hl.bind(mainMod .. " + mouse_up",   hl.dsp.focus({ workspace = "e-1" }))

-- Move/resize windows with mainMod + LMB/RMB and dragging
hl.bind(mainMod .. " + mouse:272", hl.dsp.window.drag(),   { mouse = true })
hl.bind(mainMod .. " + mouse:273", hl.dsp.window.resize(), { mouse = true })

-- Laptop multimedia keys for volume and LCD brightness
hl.bind("XF86AudioRaiseVolume", hl.dsp.exec_cmd("wpctl set-volume -l 1 @DEFAULT_AUDIO_SINK@ 5%+"), { locked = true, repeating = true })
hl.bind("XF86AudioLowerVolume", hl.dsp.exec_cmd("wpctl set-volume @DEFAULT_AUDIO_SINK@ 5%-"),      { locked = true, repeating = true })
hl.bind("XF86AudioMute",        hl.dsp.exec_cmd("wpctl set-mute @DEFAULT_AUDIO_SINK@ toggle"),     { locked = true })
hl.bind("XF86AudioMicMute",     hl.dsp.exec_cmd("wpctl set-mute @DEFAULT_AUDIO_SOURCE@ toggle"),   { locked = true })
-- brightnessctl first, so the keys work with the shell down (-c backlight: with no backlight it would take a
-- keyboard LED, Caps Lock's, as Nihil-Shell found); then the island is told, so it shows the level at once
-- instead of polling for it (services/Backlight.qml)
hl.bind("XF86MonBrightnessUp",  hl.dsp.exec_cmd("brightnessctl -c backlight -e4 -n2 set 5%+ && quickshell ipc call brightness changed"), { locked = true, repeating = true })
hl.bind("XF86MonBrightnessDown",hl.dsp.exec_cmd("brightnessctl -c backlight -e4 -n2 set 5%- && quickshell ipc call brightness changed"), { locked = true, repeating = true })

-- Requires playerctl
hl.bind("XF86AudioNext",  hl.dsp.exec_cmd("playerctl next"),       { locked = true })
hl.bind("XF86AudioPause", hl.dsp.exec_cmd("playerctl play-pause"), { locked = true })
hl.bind("XF86AudioPlay",  hl.dsp.exec_cmd("playerctl play-pause"), { locked = true })
hl.bind("XF86AudioPrev",  hl.dsp.exec_cmd("playerctl previous"),   { locked = true })
