{
  config,
  pkgs,
  ...
}:
{
  system.stateVersion = "25.05";

  boot.loader.grub = {
    enable = true;
    device = "/dev/vda";
  };

  networking = {
    hostName = "virtual-mochi";
    firewall.enable = false;
    nameservers = [ "1.1.1.1" ];
  };

  users.users.root.initialPassword = "root";
  users.users.${config.my.user.name}.initialPassword = config.my.user.name;

  security.sudo.wheelNeedsPassword = false;

  services = {
    qemuGuest.enable = true;
    openssh = {
      enable = true;
      settings.PasswordAuthentication = true;
      settings.PermitRootLogin = "no";
    };
    getty.autologinUser = config.my.user.name;
  };

  environment.systemPackages = with pkgs; [
    git
    helix
  ];
}
