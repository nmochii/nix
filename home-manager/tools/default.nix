{
  config,
  inputs,
  lib,
  pkgs,
  ...
}:
{
  imports = [
    inputs.nix-index-database.homeModules.nix-index
    ./age.nix
    ./atuin.nix
    ./bat.nix
    ./difftastic.nix
    ./eza.nix
    ./extras.nix
    ./fzf.nix
    ./gpg.nix
    ./moor.nix
    ./ripgrep.nix
    ./yazi.nix
    ./zellij.nix # tmux like
  ];

  config = lib.mkIf config.my.tools.enable {
    programs = {
      fd.enable = true;
      htop.enable = true;
      jq.enable = true;
      zoxide.enable = true;
      # Prebuilt index: command-not-found suggestions, and `, <cmd>` runs without installing.
      nix-index.enable = true;
      nix-index-database.comma.enable = true;
      nh = {
        enable = true;
        flake = config.my.user.flake; # NH_FLAKE: no `.` needed
        clean = {
          enable = true;
          extraArgs = "--keep-since 14d --keep 5";
        };
      };
    };

    home.packages = with pkgs; [
      dust # du
      hck # cut
      ouch # compress / decompress
      pik # interactive kill
      sd # sed
      tree
    ];

    home.shellAliases = {
      compress = "ouch compress";
      decompress = "ouch decompress";
      "decompress:list" = "ouch list";
    };

    programs.fish.shellAbbrs = lib.mkIf config.programs.fish.enable {
      cut = "hck";
      sed = "sd";
    };

    home.sessionPath = [
      "${config.home.homeDirectory}/.local/bin"
    ];
    home.sessionVariables = {
      PAGER = "moor";
    };
  };
}
