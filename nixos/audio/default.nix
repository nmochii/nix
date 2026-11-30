{
  config,
  lib,
  ...
}:
lib.mkIf config.my.audio.enable {
  security.rtkit.enable = true;

  services.pipewire = {
    enable = true;
    alsa.enable = true;
    alsa.support32Bit = true;
    pulse.enable = true;
  };

  users.users.${config.my.user.name}.extraGroups = [ "audio" ];
}
