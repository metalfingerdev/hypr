{
  # The programs this config starts (binds.lua), so a machine that has the config can't be missing one.
  # Optional: without Nix, install the same list yourself. nixos-dotfiles installs `default` and follows
  # its own nixpkgs, so there is one Hyprland, not two.
  description = "The programs the hypr config starts";

  inputs.nixpkgs.url = "github:nixos/nixpkgs/nixos-unstable";

  outputs = { self, nixpkgs }:
    let
      mkPackage = pkgs: pkgs.buildEnv {
        name = "hypr-runtime";
        paths = with pkgs; [ kitty yazi firefox fastfetch grimblast brightnessctl playerctl wireplumber ];
      };
    in
    {
      lib.mkPackage = mkPackage;
      packages = nixpkgs.lib.genAttrs [ "x86_64-linux" "aarch64-linux" ]
        (system: { default = mkPackage nixpkgs.legacyPackages.${system}; });
    };
}
