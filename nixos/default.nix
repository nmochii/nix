{ lib, ... }: {
  options.my = {
    audio.enable = lib.mkEnableOption "audio (PipeWire)";
    network.enable = lib.mkEnableOption "network (NetworkManager)";
  };

  imports = [
    ../users/options.nix
    ./agenix.nix
    ./audio
    ./common.nix
    ./network
  ];
}
