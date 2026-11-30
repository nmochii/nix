{
  config,
  lib,
  pkgs,
  ...
}:
{
  imports = [
    ./git.nix
    ./jjui.nix
    ./jujutsu
  ];

  config = lib.mkIf config.my.vcs.enable {
    programs.gitui.enable = true;
    home.packages = [ pkgs.tig ];
  };
}
