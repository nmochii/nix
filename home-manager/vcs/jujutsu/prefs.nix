{
  config,
  lib,
  ...
}:
{
  programs.jujutsu.settings = {
    user = {
      name = config.my.user.fullName;
      email = config.my.user.email;
    };
    signing = lib.mkIf (config.my.user.gpgKey != null) {
      behavior = "drop";
      backend = "gpg";
      key = config.my.user.gpgKey;
    };
    ui = {
      conflict-marker-style = "snapshot";
      merge-editor = lib.mkIf config.programs.goed.enable "goed";
      bookmark-list-sort-keys = [ "committer-date" ];
      diff-editor = ":builtin";
      show-cryptographic-signatures = false;
      default-command = [
        "log"
        "--config"
        "template-aliases.'format_timestamp(ts)'='ts.local().ago()'"
      ];
    };
    merge-tools.goed = lib.mkIf config.programs.goed.enable {
      program = "goed";
      diff-args = [
        "--diff"
        "$left"
        "$right"
      ];
      merge-args = [
        "--merge"
        "--name"
        "$path"
        "$base"
        "$left"
        "$right"
        "$output"
      ];
      merge-tool-edits-conflict-markers = true;
    };
    # Builtin node + ⊕ for the mega merge and ◌ for private commits.
    templates.log_node = ''
      coalesce(
        if(!self, label("elided", "~")),
        label(
          separate(" ",
            if(current_working_copy, "working_copy"),
            if(immutable, "immutable", "mutable"),
            if(conflict, "conflicted"),
            if(self.contained_in("merge"), "megamerge"),
            if(self.contained_in("private"), "private"),
          ),
          coalesce(
            if(current_working_copy, "@"),
            if(immutable, "◆"),
            if(conflict, "×"),
            if(self.contained_in("merge"), "⊕"),
            if(self.contained_in("private"), "◌"),
            "○",
          ),
        ),
      )
    '';
    colors = {
      "node megamerge" = {
        fg = "magenta";
        bold = true;
      };
      "node private".fg = "yellow";
    };
    templates.git_push_bookmark = ''description.first_line().replace(regex:":.+", "-") ++ change_id.short()'';
    git = {
      private-commits = "blacklist";
      colocate = false;
    };
    snapshot = {
      auto-update-stale = true;
    };
    revsets = {
      git-sign-on-push = if config.my.user.gpgKey != null then "~signed() & mine()" else "none()";
      log-graph-prioritize = "coalesce(merge, trunk())";
    };
  };
}
