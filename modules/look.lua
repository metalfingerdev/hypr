-- The look, as nixos-dotfiles' theming contract has it (docs/theming-contract.md there). What the theme owns
-- (border colours, gaps, border width, corners, opacity, blur amount, shadow, motion, the cursor) has its
-- neutral stock values here, used only without the theme: nixos-dotfiles' hyprland.lua, loaded after this
-- folder, sets every one of them. The rest (layout, blur fine-tuning, misc, the glass layer rule) is this
-- repo's own.

-- Options: wiki.hypr.land/Configuring/Basics/Variables, wiki.hypr.land/Configuring/Layouts/Dwindle-Layout
hl.config({
    general = {
        gaps_in  = 4,
        gaps_out = 8,

        border_size = 1,

        col = {
          active_border   = { colors = { "rgb(4a90e2)" }, angle = 90 },
          inactive_border = { colors = { "rgb(5a5a60)" }, angle = 90 },
        },

        resize_on_border = true,   -- drag a border or gap to resize
        allow_tearing = false,     -- read wiki.hypr.land/Configuring/Advanced-and-Cool/Tearing first

        layout = "dwindle",
    },

    decoration = {
        rounding       = 10,
        rounding_power = 2,

        -- The windows' material (the theme's): stock is a light frost. Fullscreen stays opaque (video,
        -- games): that one is ours. Quickshell's island reads active_opacity for its own.
        active_opacity     = 0.95,
        inactive_opacity   = 0.95,
        fullscreen_opacity = 1.0,

        -- The shadow (the theme's size, softness, darkness and offset; stock: small and soft), lying below
        -- the window, half as dark on the others. rules.lua keeps it to floating windows. All but the
        -- colours are global in Hyprland. The island is a layer, and Hyprland has no shadows for layers:
        -- Quickshell draws its own (Bar).
        shadow = {
            enabled        = true,
            range          = 12,
            render_power   = 2,
            offset         = { 0, 4 },
            scale          = 0.985, -- pulls the shadow's solid core under the window, or it shows as a dark band below it
            color          = 0x4d000000,
            color_inactive = 0x26000000,
        },

        -- The blur's amount (size x passes) is the theme's (its windows' material); how it looks is ours: a
        -- little grain, and a touch darker so text on it keeps its contrast
        blur = {
            enabled           = true,
            size              = 5,
            passes            = 2,
            noise             = 0.02,
            contrast          = 0.9,
            brightness        = 0.8,
            vibrancy          = 0.17,
            new_optimizations = true,
            xray              = false, -- blur what is really behind (other windows too), not only the wallpaper
            popups            = true,  -- menus and tooltips are glass too
        },
    },

    animations = {
        enabled = true,
    },

    dwindle = {
        preserve_split = true, -- a split keeps its direction as windows come and go
    },

    misc = {
        -- nothing of Hyprland's own behind awww's wallpaper: no mascot, no logo
        force_default_wallpaper = 1,
        disable_hyprland_logo   = true,
        -- The lock screen lives in Quickshell. Should it die while locked, a new one may take the
        -- lock over (it locks again as it starts); without this the session stays behind Hyprland's
        -- fallback screen, which nothing unlocks: a TTY or a reboot.
        allow_session_lock_restore = true,
    },
})

-- The glass layer: any layer surface (a shell, bar, launcher) named `glass`, or `glass:<something>`,
-- gets the same blur as the windows. Quickshell's island is `glass:island`. While hyprglass is loaded and on
-- (plugins.lua), its glass takes the place of this blur.
hl.layer_rule({
    name         = "glass",
    match        = { namespace = "^glass(:.+)?$" },
    blur         = true,
    -- A full-screen overlay is transparent outside what it draws: blur only that. Low, so an island set
    -- almost see-through (its Settings) keeps its glass; its shadow is a window of its own, not glass.
    ignore_alpha = 0.01,
})

-- Motion (the theme's): one curve, durations from its speed; stock is a plain ease at 250 ms. The theme sets
-- these same entries, and the island reads the windows' curve and speed from Hyprland, so windows and the
-- island move alike. Styles not of the theme (layers fade, workspaces slide, the scratchpad below) are ours.
hl.curve("Theme", { type = "bezier", points = { {0.25, 0.1}, {0.25, 1} } })

hl.animation({ leaf = "global",     enabled = true, speed = 10,    bezier = "default" })
hl.animation({ leaf = "windows",    enabled = true, speed = 2.5,   bezier = "Theme" })
hl.animation({ leaf = "windowsIn",  enabled = true, speed = 2.5,   bezier = "Theme", style = "slide" })
hl.animation({ leaf = "windowsOut", enabled = true, speed = 1.5,   bezier = "Theme", style = "slide" })
hl.animation({ leaf = "border",     enabled = true, speed = 2.875, bezier = "Theme" })
hl.animation({ leaf = "fade",       enabled = true, speed = 1.75,  bezier = "Theme" })
hl.animation({ leaf = "layers",     enabled = true, speed = 2.125, bezier = "Theme", style = "fade" })
hl.animation({ leaf = "workspaces", enabled = true, speed = 2.5,   bezier = "Theme", style = "slide" })

-- The scratchpad (Super+Escape) pops up from the bottom and drops back down, instead of sliding in
-- sideways like the numbered workspaces; Hyprland also fades it. The words name where the motion
-- starts: `bottom` moves it up, `top` moves it down.
hl.animation({ leaf = "specialWorkspaceIn",  enabled = true, speed = 3.5, bezier = "Theme", style = "slidevert bottom" })
hl.animation({ leaf = "specialWorkspaceOut", enabled = true, speed = 3.0, bezier = "Theme", style = "slidevert top"    })

hl.animation({ leaf = "zoomFactor",    enabled = true,  speed = 5,    bezier = "Theme"  })
