{
  config,
  lib,
  ...
}:
lib.mkIf (config.my.ui.enable && config.my.ui.interface == "niri") {
  programs.niri.settings = {
    layout = {
      gaps = 8;
      focus-ring.width = 1;
      center-focused-column = "never";
      default-column-width = {
        proportion = 2. / 5.;
      };
    };
    window-rules = [
      {
        geometry-corner-radius = {
          top-left = 4.;
          top-right = 4.;
          bottom-left = 4.;
          bottom-right = 4.;
        };
        clip-to-geometry = true;
      }
    ];
    cursor = {
      size = 24;
      theme = config.my.ui.cursorTheme;
    };
    input = {
      keyboard.xkb = {
        inherit (config.my.keyboard) layout variant;
        options = lib.concatStringsSep "," config.my.keyboard.options;
      };
      touchpad.natural-scroll = false;
    };
  };
}
