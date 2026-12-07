-- See https://wiki.hypr.land/Configuring/Advanced-and-Cool/Environment-variables/
-- The cursor is the theme's: nixos-dotfiles' hyprland.lua (loaded after this folder) sets it; stock without it.
hl.env("XCURSOR_SIZE", "24")
hl.env("HYPRCURSOR_SIZE", "24")
hl.env("XCURSOR_THEME", "Adwaita")
hl.env("HYPRCURSOR_THEME", "Adwaita")

-- A virtual machine's GPU can't hand Hyprland the DMA-BUFs its clients draw into (vmwgfx fails to import
-- them), so the apps Hyprland starts use software GL and give it plain shared-memory buffers instead.
local virt = os.execute("systemd-detect-virt --vm --quiet")
if virt == true or virt == 0 then hl.env("LIBGL_ALWAYS_SOFTWARE", "1") end
