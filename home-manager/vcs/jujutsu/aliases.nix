let
  label = t: "(${t})";
  wip-label = label "wip";
  private-label = label "private";
  merge-label = label "mega merge";
in
{
  programs.jujutsu.settings = {
    revset-aliases = {
      recent = "ancestors(trunk(), 10)";
      "active(rev)" = "trunk()::rev";
      current = "active(@)";
      wip = "description(substring:'${wip-label}')";
      private = "description(substring:'${private-label}')";
      # The labelled mega merge; else the nearest merge under @ (repos where the wip is the merge).
      merge = "coalesce(description(substring:'${merge-label}') & mutable(), heads(::@ & merges() & mutable()))";
      # Branch commits feeding the mega merge.
      stack = "trunk()..merge ~ merge";
      blacklist = "wip | private | merge";
      "user(x)" = "author(x) | committer(x) | author_email(x)";
      "search(s)" = "diff_lines(substring:s)";
    };
    template-aliases = {
      default_commit_description = ''
        "

        JJ: Conventional commit : feat(lang)!: add support for french
        JJ: <type>[optional scope][!: breaking changes]: <description>
        JJ: [optional body]
        JJ: [optional footer(s)]
        JJ: types: fix|feat|!feat(breaking change)|build|chore|ci|docs|style|refactor|perf|test
        "
      '';
    };
    aliases = {
      nn = [
        "new"
        "--no-edit"
      ];
      private = [
        "new"
        "-m"
        private-label
      ];
      wip = [
        "new"
        "-m"
        wip-label
      ];
      merge = [
        "new"
        "-m"
        merge-label
      ];
      merge-add = [
        "rebase"
        "-s"
        "merge & current"
        "-o"
        "merge- & current"
        "-o"
      ];
      merge-rm = [
        "util"
        "exec"
        "__jj_merge_rm"
        "--"
      ];
      # Fresh wip on top of the mega merge.
      top = [
        "new"
        "merge"
        "-m"
        wip-label
      ];
      # Move wip hunks into the branch commit that last touched them, never into the merge or trunk.
      ab = [
        "absorb"
        "--into"
        "stack"
      ];
      retrunk = [
        "rebase"
        "-s"
        "roots(mutable())"
        "-o"
        "trunk()"
        "--simplify-parents"
        "--skip-emptied"
      ];
      sync = [
        "util"
        "exec"
        "__jj_sync"
      ];
      blame = [
        "file"
        "annotate"
      ];
      fetch = [
        "git"
        "fetch"
      ];
      push = [
        "git"
        "push"
      ];
      clone = [
        "git"
        "clone"
      ];
      init = [
        "git"
        "init"
      ];
      history = [
        "util"
        "exec"
        "__jj_history"
        "--"
      ];
      ui = [
        "util"
        "exec"
        "__jj_ui"
        "--"
      ];
      tug = [
        "util"
        "exec"
        "__jj_tug"
        "--"
      ];
      branch = [
        "util"
        "exec"
        "__jj_branch"
        "--"
      ];
      pre-commit = [
        "util"
        "exec"
        "__jj_pre_commit"
      ];
    };
  };
}
