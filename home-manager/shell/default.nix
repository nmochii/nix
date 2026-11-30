{
  config,
  lib,
  pkgs,
  ...
}:
{
  imports = [
    ./fish.nix
    ./nu.nix
    ./starship.nix
  ];

  config = lib.mkIf config.my.shell.enable {
    programs = {
      bash.enable = true; # always: login shell fallback
      carapace.enable = true;
      # `nix shell` / `nix develop` / `nix-shell` open this shell instead of bash.
      nix-your-shell.enable = true;
      direnv = {
        enable = true;
        nix-direnv.enable = true;
        silent = true;
      };
    };
    # `n jq ripgrep`: your shell with those nixpkgs packages on PATH.
    home.packages = [
      (pkgs.writeShellApplication {
        name = "n";
        text = ''
          [ $# -gt 0 ] || { echo "usage: n <package>..." >&2; exit 1; }
          exec nix shell "''${@/#/nixpkgs#}" -c ${config.my.shell.program}
        '';
      })
    ];
    home.shellAliases = {
      "nix:shell" = "nix repl --expr 'import <nixpkgs> {}'";
    };
  };
}
