{
  config,
  lib,
  pkgs,
  ...
}:
lib.mkIf config.my.work.olfeo.enable {
  programs.git = {
    settings.url."ssh://git@gitlab.olfeo.tech/".insteadOf = "https://gitlab.olfeo.tech/";
  };

  programs.jujutsu.settings = {
    "--scope" = [
      {
        "--when".repositories = [
          "~/work/ekinops"
          "/home/dev/ekinops"
        ];
        signing.key = "EEE69178";
        user.email = "albert.khe@ekinops.com";
        templates.git_push_bookmark = ''description.first_line().replace(regex:"].*|\\[", "")'';
      }
    ];
    aliases = {
      "mr:new" = [
        "util"
        "exec"
        "__glab_mr_new"
        "--"
      ];
      "mr:update" = [
        "util"
        "exec"
        "__glab_mr_update"
        "--"
      ];
    };
  };

  home.packages = [
    pkgs.glab
    (pkgs.writeShellApplication {
      name = "__glab_mr_update";
      runtimeInputs = [ pkgs.glab ];
      text = ''
        branch=''${1:?usage: jj mr:update <branch>}
        description=$(__describe_mr "$branch")
        glab mr update "$branch" --title "$branch" --description "$description"
      '';
    })
    (pkgs.writeShellApplication {
      name = "__glab_mr_new";
      runtimeInputs = [ pkgs.glab ];
      text = ''
        branch=''${1:?usage: jj mr:new <branch>}
        description=$(__describe_mr "$branch")
        glab mr create --source-branch "$branch" --title "$branch" --description "$description"
      '';
    })
  ];
}
