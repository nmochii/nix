{
  config,
  lib,
  pkgs,
  inputs,
  ...
}:
{
  imports = [
    inputs.niri.homeModules.niri
    inputs.dankMaterialShell.homeModules.dank-material-shell
    inputs.dankMaterialShell.homeModules.niri
    ./dms.nix
    ./keybinds.nix
    ./prefs.nix
  ];

  config = lib.mkIf (config.my.ui.enable && config.my.ui.interface == "niri") {
    home.packages = [
      pkgs.xwayland-satellite
    ];
    programs.niri = {
      enable = true;
      # niri from our nixpkgs: the pinned niri-flake's own build no longer evaluates against it.
      package = pkgs.niri;
    };
  };
}
