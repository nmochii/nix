{
  config,
  lib,
  ...
}:
lib.mkIf config.my.network.enable {
  networking.networkmanager.enable = true;

  users.users.${config.my.user.name}.extraGroups = [ "networkmanager" ];
}
