{
  config,
  lib,
  pkgs,
  ...
}:
{
  imports = [
    ./notes.nix
    ./posting.nix
    ./ssh.nix
    ./yt-dlp.nix
  ];

  config = lib.mkIf (config.my.tools.enable && config.my.tools.extras.enable) {
    programs = {
      asciinema.enable = true;
      eilmeldung.enable = true; # rss
      topgrade.enable = true;
    };

    home.packages = with pkgs; [
      hyperfine
      imagemagick
      rustnet # network analyzer
      typst
      viu
      xleak # excel
    ];

    home.shellAliases = {
      benchmark = "hyperfine";
      rss = "eilmeldung";
      rustnet = "sudo ${pkgs.rustnet}/bin/rustnet";
    };
  };
}
