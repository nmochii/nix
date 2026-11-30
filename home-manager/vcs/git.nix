{
  config,
  lib,
  ...
}:
lib.mkIf config.my.vcs.enable {
  programs.git = {
    enable = true;
    signing = lib.mkIf (config.my.user.gpgKey != null) {
      key = config.my.user.gpgKey;
      signByDefault = true;
    };
    ignores = [
      "node_modules"
      ".cache"
      ".direnv"
      ".envrc"
      ".venv"
      "scratch"
      "workspaces"
      ".cursor"
      ".goed"
    ];
    settings = {
      user = {
        name = config.my.user.fullName;
        email = config.my.user.email;
      };
      alias = {
        cleanup = "!git branch --merged | grep -v '\\*\\|main\\|master' | xargs -n 1 -r git branch -d";
        history = "log --stat --oneline --graph --all";
        root = "rev-parse --show-toplevel";
        showx = "show --ext-diff";
        logx = "log --ext-diff";
      };
      branch.sort = "-committerdate";
      diff.ansible-vault.textconv = "ansible-vault view";
      diff.algorithm = "histogram";
      diff.colorMoved = "default";
      fetch.prune = true;
      fetch.all = true;
      help.autocorrect = "prompt";
      init.defaultBranch = "main";
      merge.conflictStyle = "zdiff3";
      push.default = "current";
      push.autoSetupRemote = true;
      pull.rebase = true;
      rebase.autoStash = true;
      rebase.updateRefs = true;
      rerere.enabled = true;
      rerere.autoupdate = true;
    };
  };
}
