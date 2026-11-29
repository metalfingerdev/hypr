-- Software GL for the apps Hyprland starts (kitty and the rest): they then hand Hyprland plain
-- shared-memory buffers, since it fails to import the DMA-BUFs vmwgfx gives them.
hl.env("LIBGL_ALWAYS_SOFTWARE", "1")
