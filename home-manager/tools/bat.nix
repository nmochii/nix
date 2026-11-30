{
  config,
  lib,
  pkgs,
  ...
}:
lib.mkIf config.my.tools.enable {
  programs.bat = {
    enable = true;
    config = {
      theme = "Nord";
    };
    extraPackages = with pkgs.bat-extras; [
      batman
      batgrep
      batdiff
    ];
  };

  # Coloured man pages.
  home.sessionVariables = {
    MANPAGER = "sh -c 'col -bx | bat -l man -p'";
    MANROFFOPT = "-c";
  };
}
