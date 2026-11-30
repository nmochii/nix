{
  nixpkgs,
  home-manager,
  inputs,
}:
{
  hostModule,
  system,
  user,
}:
let
  pkgs = import nixpkgs {
    inherit system;
    config.allowUnfree = true;
  };
  hm = import ./hm.nix { inherit inputs; } { inherit system user; };
in
home-manager.lib.homeManagerConfiguration {
  inherit pkgs;
  inherit (hm) extraSpecialArgs;
  modules = hm.modules ++ [
    {
      programs.home-manager.enable = true;
      # Both inputs track unstable; HM master bumps its release number later than nixpkgs.
      home.enableNixpkgsReleaseCheck = false;
      home.shellAliases = {
        hms = "nh home switch";
        up = "nh home switch --update --ask"; # bump every flake input, show the diff, ask before applying
      };
      # ~/.config/nix/nix.conf: the host OS does not manage Nix settings.
      nix = {
        package = pkgs.nix;
        settings = {
          experimental-features = [
            "nix-command"
            "flakes"
          ];
          warn-dirty = false;
          # ~/.nix-profile, ~/.nix-defexpr, … under ~/.local/state and ~/.config.
          use-xdg-base-directories = true;
        };
      };
    }
    hostModule
  ];
}
