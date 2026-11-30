{
  config,
  inputs,
  lib,
  pkgs,
  ...
}:
let
  inherit (lib) mkEnableOption mkOption types;
in
{
  options.my = {
    editor.enable = mkEnableOption "editor";
    shell.enable = mkEnableOption "shell";
    terminal = {
      enable = mkEnableOption "terminal";
      program = mkOption {
        type = types.enum [
          "ghostty"
          "kitty"
        ];
      };
      font = {
        name = mkOption {
          type = types.str;
          default = "Iosevka Nerd Font";
        };
        package = mkOption {
          type = types.package;
          default = pkgs.nerd-fonts.iosevka;
        };
        size = mkOption {
          type = types.int;
          default = 14;
        };
      };
    };
    tools = {
      enable = mkEnableOption "CLI tools";
      extras.enable = mkEnableOption "more CLI tools";
    };
    ui = {
      enable = mkEnableOption "desktop UI";
      interface = mkOption {
        type = types.enum [
          "niri"
          "gnome"
        ];
      };
      wallpaper = mkOption {
        type = types.str;
        description = "File name inside the assets input.";
      };
      cursorTheme = mkOption { type = types.str; };
      theme = mkOption {
        type = types.str;
        description = "GTK theme from pkgs.yaru-theme (e.g. Yaru-dark); icons are Yaru.";
      };
    };
    vcs.enable = mkEnableOption "version control";
    work.olfeo.enable = mkEnableOption "Olfeo work setup (secrets, bookmarks, GitLab MRs)";
  };

  imports = [
    ../users/options.nix
    ./editor
    ./extras/olfeo
    ./shell
    ./terminal
    ./tools
    ./ui
    ./vcs
  ];

  config = {
    # The NixOS home-manager module sets these itself.
    home.username = lib.mkDefault config.my.user.name;
    home.homeDirectory = lib.mkDefault "/home/${config.my.user.name}";
    home.preferXdgDirectories = true;
    home.keyboard = { inherit (config.my.keyboard) layout variant options; };

    # `nixpkgs#…`, `<nixpkgs>` and nix-shell use the same nixpkgs as this flake.
    nix.registry.nixpkgs.flake = inputs.nixpkgs;
    nix.nixPath = [ "nixpkgs=${inputs.nixpkgs}" ];
  };
}
