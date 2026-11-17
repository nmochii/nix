{
  config,
  lib,
  user,
  ...
}:
lib.mkIf config.modules.vcs.enable {
  programs.jujutsu.settings = {
    user = {
      name = user.fullName;
      email = user.email;
    };
    signing = {
      behavior = "drop";
      backend = "gpg";
      key = user.gpgKey;
    };
    ui = {
      editor = user.editor;
      conflict-marker-style = "snapshot";
      merge-editor = "goed";
      bookmark-list-sort-keys = ["committer-date"];
      diff-editor = ":builtin";
      show-cryptographic-signatures = false;
      default-command = [
        "log"
        "--config"
        "template-aliases.'format_timestamp(ts)'='ts.local().ago()'"
      ];
    };
    merge-tools.goed = {
      program = "goed";
      diff-args = ["--diff" "$left" "$right"];
      merge-args = ["--merge" "--name" "$path" "$base" "$left" "$right" "$output"];
      merge-tool-edits-conflict-markers = true;
    };
    templates.git_push_bookmark = ''description.first_line().replace(regex:":.+", "-") ++ change_id.short()'';
    git = {
      auto-local-bookmark = false;
      private-commits = "blacklist";
      subprocess = true; # use git instead of libgit2
      colocate = false;
    };
    snapshot = {
      auto-update-stale = true;
    };
    revsets = {
      git-sign-on-push = if user.gpgKey != "" then "~signed() & mine()" else "none()";
      log-graph-prioritize = "coalesce(merge, trunk())";
    };
  };
}
