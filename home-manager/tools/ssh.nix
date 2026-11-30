{
  inputs,
  system,
  config,
  lib,
  ...
}:
lib.mkIf (config.my.tools.enable && config.my.tools.extras.enable) {
  programs.ssh = {
    enable = true;
    enableDefaultConfig = false;
    settings = {
      "github.com" = {
        IdentityFile = "${config.my.user.SSoT}/ssh/github";
      };
      # Passphrase once per session.
      "*".AddKeysToAgent = "yes";
    };
  };

  # GNOME already runs an agent (gcr); elsewhere start one.
  services.ssh-agent.enable = !(config.my.ui.enable && config.my.ui.interface == "gnome");

  home.packages = [
    inputs.purple.packages.${system}.default
  ];

  home.shellAliases = {
    "ssh:ui" = "purple --config ${config.my.user.SSoT}/ssh/purple/conf";
  };
}
