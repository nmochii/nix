{
  config,
  lib,
  ...
}:
lib.mkIf (config.my.shell.enable && config.my.shell.program == "nu") {
  home.shell.enableNushellIntegration = true;

  programs.nushell = {
    enable = true;
    loadSessionVariables = true; # EDITOR, PAGER, … like the other shells
    settings = {
      edit_mode = "emacs";
      show_banner = false;
    };
    shellAliases = {
      fg = "job unfreeze";
      jobs = "job list";
      l = "ls";
      ll = "ls -l";
      la = "ls -la";
    };
  };
}
