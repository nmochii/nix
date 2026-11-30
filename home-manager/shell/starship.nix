{
  config,
  lib,
  ...
}:
lib.mkIf config.my.shell.enable {
  programs.starship = {
    enable = true;
    settings = {
      add_newline = false;
      command_timeout = 1000;
      format = "$hostname$nix_shell$directory$jobs$character";
      right_format = "$cmd_duration$python$git_branch\${custom.jj}";
      cmd_duration = {
        show_milliseconds = true;
        format = "[$duration]($style) ";
        style = "bold yellow";
      };
      directory = {
        truncation_length = 3;
        truncate_to_repo = true;
      };
      hostname = {
        ssh_only = true;
        format = "[$hostname](bold blue):";
      };
      character = {
        success_symbol = "[>>](bold green)";
        error_symbol = "[>>](bold red)";
      };
      python = {
        format = "$virtualenv [$version](green) ";
        version_format = "$major.$minor";
      };
      nix_shell.format = "[󰘧]($style) ";
      git_branch = {
        format = "[$symbol$branch(:$remote_branch)]($style) ";
        disabled = config.programs.jujutsu.enable;
      };
      # https://github.com/jj-vcs/jj/wiki/Starship
      custom.jj = {
        command = "__jj_prompt";
        when = "jj root --ignore-working-copy --quiet";
        symbol = "[](bold purple)";
        format = "[$symbol ($output)]($style) ";
        disabled = !config.programs.jujutsu.enable;
        shell = [
          "sh"
          "--norc"
          "--noprofile"
        ];
      };
    };
  };
}
