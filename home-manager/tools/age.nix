{
  config,
  inputs,
  lib,
  pkgs,
  system,
  ...
}:
lib.mkIf config.my.tools.enable {
  home.packages = [
    pkgs.age
    inputs.agenix.packages.${system}.default
    # agenix with this host's identities, from my.user.flake's secrets/ (rules: secrets/secrets.nix), from any directory.
    # `secrets -e olfeo/pgpass.age` edits, `secrets -r` re-encrypts after a key change.
    (pkgs.writeShellApplication {
      name = "secrets";
      runtimeInputs = [ inputs.agenix.packages.${system}.default ];
      text = ''
        cd ${config.my.user.flake}/secrets
        exec agenix ${
          lib.concatMapStringsSep " " (p: "-i ${lib.escapeShellArg p}") config.age.identityPaths
        } "$@"
      '';
    })
  ];

  age.identityPaths = [
    "${config.my.user.SSoT}/secrets/personal.age.txt"
  ];
}
