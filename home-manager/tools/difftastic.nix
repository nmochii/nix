{
  config,
  lib,
  ...
}:
lib.mkIf config.my.tools.enable {
  programs.difftastic = {
    enable = true;
    git = {
      enable = true;
      mode = "difftool"; # keep `git diff` a real patch; `git difftool` for difftastic
    };
  };

  programs.jujutsu.settings = lib.mkIf config.programs.jujutsu.enable {
    merge-tools.difft = {
      program = "difft";
      diff-args = [
        "--color=always"
        "--sort-paths"
        "$left"
        "$right"
      ];
    };
    aliases.difft = [
      "diff"
      "--tool"
      "difft"
    ];
  };
}
