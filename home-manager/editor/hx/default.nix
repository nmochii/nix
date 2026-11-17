{
  config,
  lib,
  ...
}: {
  imports = [
    ./languages.nix
    ./keybinds.nix
    ./prefs.nix
    ./theme.nix
  ];

  config = lib.mkIf config.modules.editor.enable {
    programs.helix.enable = true;
  };
}
