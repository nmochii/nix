# Only the Olfeo MR scripts use it, so it follows my.work.olfeo.enable.
{
  config,
  lib,
  pkgs,
  ...
}:
lib.mkIf config.my.work.olfeo.enable {
  home.packages = [
    pkgs.cursor-cli
    # Prints the MR description for <branch> on stdout once accepted; exits 1 when discarded.
    (pkgs.writeShellApplication {
      name = "__describe_mr";
      runtimeInputs = [ pkgs.cursor-cli ];
      text = ''
        [[ $# = 1 ]] || { echo "usage: __describe_mr <branch>" >&2; exit 1; }

        tmp=$(mktemp --suffix=.md)
        trap 'rm -f "$tmp"' EXIT
        cursor-agent -p "/mr-description for $1" > "$tmp"

        while true; do
          read -r -p "edit (e) / save (y) / discard (q) [e]: " action < /dev/tty
          case $action in
            y) cat "$tmp"; exit 0 ;;
            q) exit 1 ;;
            *) "''${EDITOR:-vi}" "$tmp" < /dev/tty > /dev/tty ;;
          esac
        done
      '';
    })
  ];

  home.shellAliases = {
    agent = "cursor-agent --plan";
  };
}
