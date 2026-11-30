{
  config,
  lib,
  ...
}:
lib.mkIf (config.my.shell.enable && config.my.shell.program == "fish") {
  home.shell.enableFishIntegration = true;

  programs.fish = {
    enable = true;
    interactiveShellInit = ''
      set fish_greeting # Disable greeting
    '';
  };
}
