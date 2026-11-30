{
  config,
  lib,
  ...
}:
{
  imports = [
    ./keybinds.nix
    ./prefs.nix
    ./theme.nix
  ];

  config = lib.mkIf (config.my.terminal.enable && config.my.terminal.program == "kitty") {
    programs.kitty.enable = true;
    home.shellAliases.icat = "kitten icat";
  };
}
