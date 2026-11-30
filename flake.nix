{
  inputs = {
    assets = {
      url = "github:nmochii/nix/assets?dir=assets";
      flake = false;
    };
    nixpkgs.url = "github:nixos/nixpkgs/nixos-unstable";
    home-manager = {
      url = "github:nix-community/home-manager";
      inputs.nixpkgs.follows = "nixpkgs";
    };
    agenix = {
      url = "github:ryantm/agenix";
      inputs.nixpkgs.follows = "nixpkgs";
    };
    niri = {
      url = "github:sodiboo/niri-flake/9ee3e13b60643448228353097880521658b2fe0e";
      inputs.nixpkgs.follows = "nixpkgs";
    };
    dankMaterialShell = {
      url = "github:AvengeMedia/DankMaterialShell/f1cb53422ff521ca65c8d0368eeca434f147a089";
      inputs.nixpkgs.follows = "nixpkgs";
    };
    purple = {
      url = "github:erickochen/purple/7129145952be6bb92022d43b4a25a8b38e88f595";
      inputs.nixpkgs.follows = "nixpkgs";
    };
    clin = {
      url = "github:reekta92/clin-rs/1fe504243bde1dc557f3be0930c6af3adda1d69a";
      inputs.nixpkgs.follows = "nixpkgs";
    };
    nix-index-database = {
      url = "github:nix-community/nix-index-database";
      inputs.nixpkgs.follows = "nixpkgs";
    };
    treefmt-nix = {
      url = "github:numtide/treefmt-nix";
      inputs.nixpkgs.follows = "nixpkgs";
    };
    goed = {
      url = "git+ssh://git@github.com/nmochii/goed";
      inputs.nixpkgs.follows = "nixpkgs";
    };
  };

  outputs =
    inputs@{
      self,
      nixpkgs,
      home-manager,
      ...
    }:
    let
      system = "x86_64-linux";
      pkgs = nixpkgs.legacyPackages.${system};
      mkHome = import ./lib/mkHome.nix {
        inherit home-manager nixpkgs inputs;
      };
      mkSystem = import ./lib/mkSystem.nix {
        inherit nixpkgs inputs;
      };
      # `nix fmt`: nixfmt (official style), shfmt, taplo. `nix fmt -- --ci` only checks.
      treefmt = inputs.treefmt-nix.lib.evalModule pkgs {
        projectRootFile = "flake.nix";
        programs = {
          nixfmt.enable = true;
          shfmt.enable = true;
          taplo.enable = true;
        };
      };
    in
    {
      homeConfigurations = {
        "akhe@agent-mochi" = mkHome {
          inherit system;
          hostModule = ./hosts/agent-mochi;
          user = ./users/akhe.nix;
        };
      };
      nixosConfigurations = {
        virtual-mochi = mkSystem {
          inherit system;
          hostModule = ./hosts/virtual-mochi;
          user = ./users/akhe.nix;
        };
      };

      formatter.${system} = treefmt.config.build.wrapper;

      # `nix flake check --no-build` evaluates every host; without the flag it also builds them.
      checks.${system} =
        nixpkgs.lib.mapAttrs' (
          name: cfg: nixpkgs.lib.nameValuePair "home-${name}" cfg.activationPackage
        ) self.homeConfigurations
        // nixpkgs.lib.mapAttrs' (
          name: cfg: nixpkgs.lib.nameValuePair "nixos-${name}" cfg.config.system.build.toplevel
        ) self.nixosConfigurations
        // {
          # Evaluation only: the derivation records the matrix config's drvPath without
          # depending on it, so a full `nix flake check` doesn't build niri, DMS, ….
          home-matrix = pkgs.writeText "home-matrix" (
            builtins.unsafeDiscardStringContext
              (mkHome {
                inherit system;
                hostModule = ./lib/matrix.nix;
                user = ./users/akhe.nix;
              }).activationPackage.drvPath
          );
          # Unused code and Nix anti-patterns (rules: statix.toml).
          lint = pkgs.runCommand "check-lint" { } ''
            cd ${self}
            ${pkgs.deadnix}/bin/deadnix --fail --exclude hosts/*/hardware-configuration.nix -- .
            ${pkgs.statix}/bin/statix check .
            touch $out
          '';
          format = treefmt.config.build.check self;
        };
    };
}
