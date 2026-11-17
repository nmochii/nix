{
  config,
  lib,
  user,
  ...
}: lib.mkIf config.modules.terminal.enable {
    programs.ghostty.settings = {
      font-family = "Iosevka Nerd Font";
      font-size = 14;
      maximize = true;
      window-decoration = false;
      theme = "Solarized Dark Higher Contrast";
      command = user.shell;
      mouse-hide-while-typing = true;
      mouse-scroll-multiplier = 3;
      background-opacity = 0.96;
      unfocused-split-opacity = 0.70;
      tab-inherit-working-directory = false;
    };
  }
