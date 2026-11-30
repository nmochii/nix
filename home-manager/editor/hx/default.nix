{
  config,
  lib,
  ...
}:
{
  imports = [
    ./languages.nix
    ./keybinds.nix
    ./prefs.nix
    ./theme.nix
  ];

  config = lib.mkIf (config.my.editor.enable && config.my.editor.program == "hx") {
    programs.helix.enable = true;
  };
}
