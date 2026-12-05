{
  # The programs this config starts (binds.lua), so a machine that has the config can't be missing one.
  # Optional: without Nix, install the same list yourself. nixos-dotfiles doesn't use it: there each of
  # these is a feature of its own, which its hyprland feature brings along.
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
