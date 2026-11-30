{
  config,
  lib,
  pkgs,
  ...
}:
let
  bookmark-pattern = "regex:'^\\[[^]]+\\] ?'";
in
lib.mkIf config.programs.jujutsu.enable {
  home.packages = [
    (pkgs.writeShellApplication {
      name = "__jj_prompt";
      runtimeInputs = [ config.programs.jujutsu.package ];
      text = ''
        jj log -r "current & (bookmarks() | @)" --ignore-working-copy --no-graph -T "
          separate(' < ',
            if (current_working_copy, truncate_end(10, description.first_line().replace(${bookmark-pattern}, ${"''"}), '…')),
            bookmarks.map(|b| truncate_end(10, b.name(), '…')).join(' '),
          ) ++ ' '
        "
      '';
    })
    (pkgs.writeShellApplication {
      name = "__jj_tug";
      runtimeInputs = [
        config.programs.jujutsu.package
        pkgs.gnugrep
      ];
      text = ''
        # Advance each bookmark on the current stack to the head of its own branch,
        # skipping wip / private / merge commits. Args filter bookmark names (grep).
        bookmarks=$(jj bookmark list --ignore-working-copy -r current -T 'if(!remote, name ++ "\n")' | grep -Ev '^(main|master)$' || true)
        if [[ $# -gt 0 ]]; then
          bookmarks=$(grep "$*" <<<"$bookmarks" || true)
        fi
        for bookmark in $bookmarks; do
          jj bookmark advance --ignore-working-copy "exact:$bookmark" \
            --to "heads(bookmarks(exact:'$bookmark')::@ ~ blacklist)" 2>/dev/null || true
        done
      '';
    })
    (pkgs.writeShellApplication {
      name = "__jj_branch";
      runtimeInputs = [ config.programs.jujutsu.package ];
      text = ''
        jj new --insert-after 'trunk()' --insert-before merge --no-edit "$@"
      '';
    })
    (pkgs.writeShellApplication {
      name = "__jj_merge_rm";
      runtimeInputs = [ config.programs.jujutsu.package ];
      text = ''
        # Drop the branch containing the given revision from the mega merge parents.
        [[ $# = 1 ]] || { echo "usage: jj merge-rm <rev>" >&2; exit 1; }
        jj rebase -s merge -o "merge- ~ ($1)::"
      '';
    })
    (pkgs.writeShellApplication {
      name = "__jj_sync";
      runtimeInputs = [ config.programs.jujutsu.package ];
      text = ''
        jj git fetch && jj retrunk
      '';
    })
    (pkgs.writeShellApplication {
      name = "__jj_pre_commit";
      runtimeInputs = [
        config.programs.jujutsu.package
        pkgs.coreutils
      ];
      text = ''
        # Runs pre-commit on the stack's files in a new commit on top of @.
        # Hook fixes stay there as "pre-commit"; nothing changed => back to @-.
        command -v pre-commit > /dev/null || { echo "pre-commit not found" >&2; exit 1; }
        mapfile -t files < <(jj log -r stack --no-graph --ignore-working-copy -T 'self.diff().files().filter(|f| f.status() != "removed").map(|f| f.path().display() ++ "\n").join("")' | sort -u)
        (( ''${#files[@]} )) || { echo "no files changed in the stack" >&2; exit 0; }

        jj new || exit 1
        status=0
        pre-commit run --files "''${files[@]}" || status=$?
        if [[ -n $(jj diff -r @ --name-only) ]]; then
          jj describe -m "pre-commit"
        else
          jj edit @-
        fi
        exit "$status"
      '';
    })
    (pkgs.writeShellApplication {
      name = "__jj_history";
      runtimeInputs = [ config.programs.jujutsu.package ];
      text = ''
        file=''${1:?usage: jj history <file> [jj log args]}
        shift
        jj log -r "files('$file')" "$@"
      '';
    })
  ];
}
