# hypr

Hyprland config in Lua. `hyprland.lua` runs every file under `modules/` (binds, input, look, monitors, rules, plugins... and any you add), each on its own, so one that fails does not stop the rest. awww and quickshell are systemd user services of the graphical session.

Normally deployed as a flake input (`flake = false`) by
[nixos-dotfiles](https://github.com/metalfingerdev/nixos-dotfiles), which links it read-only to
`~/.config/hypr` ([docs/dotfiles.md](https://github.com/metalfingerdev/nixos-dotfiles/blob/main/docs/dotfiles.md)).

A machine that needs more than the defaults (every screen at its highest refresh rate, a US keyboard with Caps as
Escape, software GL in a VM) adds files in `hosts/<hostname>/` (the name is `/etc/hostname`), which load after `modules/` and can override anything. The
island (quickshell repo) writes `~/.config/island/hyprland.lua`, which loads last. You need a Hyprland
with Lua config support, and the plugins from `modules/plugins.lua` if you keep them.

## Without NixOS

Clone it into the XDG config dir, or clone it elsewhere and symlink or copy it:

```sh
git clone https://github.com/metalfingerdev/hypr.git "${XDG_CONFIG_HOME:-$HOME/.config}/hypr"
# or: ln -s ~/src/hypr "${XDG_CONFIG_HOME:-$HOME/.config}/hypr"
```
