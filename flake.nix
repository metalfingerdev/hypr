{
  # Optional: the programs this config starts, so whoever deploys it with Nix can't leave one out.
  # No inputs: it takes the consumer's pkgs, so nothing here pins a second nixpkgs or Hyprland.
  # hyprland.lua puts them at the end of PATH from ~/.local/lib/hyprland/runtime/bin, so an app the
  # system already installs (a wrapped Firefox, a configured kitty) still wins.
  outputs = { self }: {
    lib.runtimePackages = pkgs: {
      inherit (pkgs) kitty yazi firefox fastfetch grimblast brightnessctl playerctl wireplumber;
    };
  };
}
