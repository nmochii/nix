{
  config,
  lib,
  pkgs,
  ...
}:
lib.mkIf config.programs.jujutsu.enable {
  programs.jjui = {
    enable = true;
    settings = {
      # https://github.com/idursun/jjui/blob/main/internal/config/default/config.toml
      keys.preview = {
        scroll_up = [ "{" ];
        scroll_down = [ "}" ];
        half_page_up = [ "[" ];
        half_page_down = [ "]" ];
        expand = [ "=" ];
        shrink = [ "-" ];
      };
      preview = lib.mkIf config.programs.difftastic.enable {
        revision_command = [
          "show"
          "--color"
          "always"
          "-r"
          "$change_id"
          "--tool"
          "difft"
        ];
        oplog_command = [
          "op"
          "show"
          "$operation_id"
          "--color"
          "always"
          "--tool"
          "difft"
        ];
        file_command = [
          "diff"
          "--color"
          "always"
          "-r"
          "$change_id"
          "$file"
          "--tool"
          "difft"
        ];
      };
    };
  };
  home.packages = [
    (pkgs.writeShellApplication {
      name = "__jj_ui";
      runtimeInputs = [ pkgs.jjui ];
      text = ''
        if [ $# -eq 1 ] && [ -e "$1" ]; then
          jjui -r "files('$1')"
        elif [ $# -eq 0 ]; then
          jjui -r ".."
        else
          jjui "''${@}"
        fi
      '';
    })
  ];
}
