{
  config,
  lib,
  ...
}:
{
  imports = [
    ./prefs.nix
    ./aliases.nix
    ./fix.nix
    ./scripts.nix
  ];

  config = lib.mkIf (config.my.vcs.enable && config.my.vcs.program == "jj") {
    programs.jujutsu.enable = true;
    home.shellAliases = {
      "j" = "jj";
    };
  };
}
