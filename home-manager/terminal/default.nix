{
  config,
  lib,
  ...
}:
{
  imports = [
    ./ghostty
    ./kitty
  ];

  # Install my.terminal.font; don't rely on the host having it.
  config = lib.mkIf config.my.terminal.enable {
    fonts.fontconfig.enable = true;
    home.packages = [ config.my.terminal.font.package ];
  };
}
