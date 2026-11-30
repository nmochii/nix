{
  config,
  lib,
  pkgs,
  ...
}:
let
  shell = config.my.shell.program;
  shellPkgs = {
    inherit (pkgs) fish bash;
    nu = pkgs.nushell;
  };
in
{
  users.users.${config.my.user.name} = {
    isNormalUser = true;
    description = config.my.user.fullName;
    extraGroups = [ "wheel" ];
    shell = shellPkgs.${shell};
  };

  services.xserver.xkb = {
    inherit (config.my.keyboard) layout variant;
    options = lib.concatStringsSep "," config.my.keyboard.options;
  };

  time.timeZone = "Europe/Paris";
  i18n = {
    defaultLocale = "en_US.UTF-8";
    extraLocaleSettings = {
      LC_ADDRESS = "fr_FR.UTF-8";
      LC_IDENTIFICATION = "fr_FR.UTF-8";
      LC_MEASUREMENT = "fr_FR.UTF-8";
      LC_MONETARY = "fr_FR.UTF-8";
      LC_NAME = "fr_FR.UTF-8";
      LC_NUMERIC = "fr_FR.UTF-8";
      LC_PAPER = "fr_FR.UTF-8";
      LC_TELEPHONE = "fr_FR.UTF-8";
      LC_TIME = "fr_FR.UTF-8";
    };
  };

  nix.settings = {
    experimental-features = [
      "nix-command"
      "flakes"
    ];
    warn-dirty = false;
    use-xdg-base-directories = true;
    trusted-users = [
      "root"
      config.my.user.name
    ];
  };
  nix.optimise.automatic = true;

  # Same flow as home-manager's hms / up.
  programs.nh = {
    enable = true;
    flake = config.my.user.flake;
    clean = {
      enable = true;
      extraArgs = "--keep-since 14d --keep 5";
    };
  };
  environment.shellAliases = {
    os = "nh os switch";
    os-up = "nh os switch --update --ask";
  };

  nixpkgs.config.allowUnfree = true;

  programs.fish.enable = shell == "fish";
  programs.nushell.enable = shell == "nu";
}
