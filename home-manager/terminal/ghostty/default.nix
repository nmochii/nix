{
  config,
  lib,
  ...
}:
{
  imports = [
    ./keybinds.nix
    ./prefs.nix
  ];

  config = lib.mkIf (config.my.terminal.enable && config.my.terminal.program == "ghostty") {
    programs.ghostty.enable = true;
  };
}
