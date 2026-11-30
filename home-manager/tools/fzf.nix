{
  config,
  lib,
  pkgs,
  ...
}:
lib.mkIf config.my.tools.enable {
  programs.fzf =
    let
      preview = [
        "--preview '__show_file_or_dir_preview {}'"
        "--preview-window '75%'"
      ];
    in
    {
      enable = true;
      defaultCommand = "fd --type f --hidden --exclude .git";
      defaultOptions = [
        "--layout=reverse"
        "--border"
        "--cycle"
      ];
      fileWidget = {
        command = "fd";
        options = preview;
      };
      changeDirWidget = {
        command = "fd --type d";
        options = preview;
      };
      # Ctrl-R is fzf's unless atuin is on (Ctrl-T / Alt-C stay fzf).
      historyWidget.command = lib.mkIf config.programs.atuin.enable "";
    };

  home.packages = [
    (pkgs.writeShellApplication {
      name = "__show_file_or_dir_preview";
      runtimeInputs = [
        pkgs.eza
        pkgs.bat
        pkgs.coreutils
      ];
      text = ''
        if [ -d "$1" ]; then
          eza --tree --color=always "$1" | head -n 100
        else
          bat -n --color=always --line-range :100 "$1"
        fi
      '';
    })
    (pkgs.writeShellApplication {
      name = "f";
      runtimeInputs = [ pkgs.fzf ];
      text = ''
        fzf \
          --cycle \
          --preview "command __show_file_or_dir_preview {}" \
          --preview-window '75%' \
          --bind "enter:become(${"EDITOR:-vi"} {})"
      '';
    })
    (pkgs.writeShellApplication {
      name = "fde";
      runtimeInputs = [
        pkgs.fd
        pkgs.fzf
      ];
      text = ''
        fd -i "''${@}" | fzf \
          --cycle \
          --preview "command __show_file_or_dir_preview {}" \
          --preview-window 'up,80%,border-bottom' \
          --bind "enter:become(${"EDITOR:-vi"} {})"
      '';
    })
    (pkgs.writeShellApplication {
      name = "rge";
      runtimeInputs = [
        pkgs.ripgrep
        pkgs.fzf
        pkgs.bat
      ];
      text = ''
        if [ "$#" -lt 1 ]; then
          exit 1
        fi
        rg -S --color=ansi --no-heading --line-number "''${@}" | fzf -d':' --ansi \
        --cycle \
        --preview "command bat -p --color=always {1} --highlight-line {2}" \
        --preview-window 'up,80%,border-bottom,+{2}/2' \
        --bind "enter:become(${"EDITOR:-vi"} +{2} {1})"
      '';
    })
  ];
}
