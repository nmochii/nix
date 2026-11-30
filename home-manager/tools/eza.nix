{
  config,
  lib,
  ...
}:
lib.mkIf config.my.tools.enable {
  programs.eza = {
    enable = config.my.shell.program != "nu";
    git = true;
    icons = "auto";
  };

  home.shellAliases = lib.mkIf config.programs.eza.enable {
    l = "eza -l";
  };

  programs.fish.shellAbbrs = lib.mkIf config.programs.fish.enable {
    ls = "eza";
    sl = "eza";
    la = "eza -lag";
  };
}
