{
  config,
  lib,
  ...
}:
{
  home.sessionVariables.EDITOR = lib.mkIf config.my.editor.enable config.my.editor.program;

  imports = [
    ./extras.nix
    ./goed
    ./hx
  ];
}
