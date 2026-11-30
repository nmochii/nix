{
  nixpkgs,
  inputs,
}:
{
  hostModule,
  system,
  user,
}:
let
  hm = import ./hm.nix { inherit inputs; } { inherit system user; };
  homeConf = hostModule + "/home.nix";
in
nixpkgs.lib.nixosSystem {
  specialArgs = { inherit inputs; };
  modules = [
    ../nixos
    user
    hostModule
  ]
  ++ nixpkgs.lib.optionals (builtins.pathExists homeConf) [
    inputs.home-manager.nixosModules.home-manager
    ({ config, ... }: {
      home-manager = {
        useUserPackages = true;
        useGlobalPkgs = true;
        inherit (hm) extraSpecialArgs;
        users.${config.my.user.name}.imports = hm.modules ++ [ homeConf ];
      };
    })
  ];
}
