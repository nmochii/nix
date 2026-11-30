# Shell history in SQLite with cwd / exit code / duration. Ctrl-R: full search
# (Ctrl-R again cycles global / host / session / directory); Up: this directory only.
# Local only: no sync unless `atuin login` is run.
{
  config,
  lib,
  ...
}:
lib.mkIf config.my.tools.enable {
  programs.atuin = {
    enable = true;
    settings = {
      style = "compact";
      inline_height = 20;
      enter_accept = false; # Enter puts the command on the prompt to edit first
      filter_mode_shell_up_key_binding = "directory";
      update_check = false;
      history_filter = [ "^ " ]; # leading space keeps a command out of history
    };
  };
}
