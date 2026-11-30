{
  config,
  inputs,
  lib,
  pkgs,
  ...
}:
let
  kb = config.my.keyboard;
  extensions = with pkgs.gnomeExtensions; [
    clipboard-history
    system-monitor
    places-status-indicator
  ];
in
lib.mkIf config.my.ui.enable {
  home.packages = extensions;

  # Ships the themes instead of relying on Ubuntu's; also sets the matching dconf keys.
  gtk = {
    enable = true;
    theme = {
      name = config.my.ui.theme;
      package = pkgs.yaru-theme;
    };
    iconTheme = {
      name = "Yaru";
      package = pkgs.yaru-theme;
    };
    gtk4.theme = null; # libadwaita apps follow color-scheme, not a GTK theme
  };

  dconf.settings = {
    "org/gnome/mutter" = {
      dynamic-workspaces = false;
    };
    "org/gnome/desktop/input-sources" = {
      sources = [
        (lib.gvariant.mkTuple [
          "xkb"
          (kb.layout + lib.optionalString (kb.variant != "") "+${kb.variant}")
        ])
      ];
      xkb-options = kb.options;
    };
    "org/gnome/desktop/background" = {
      picture-uri = "file://${inputs.assets}/${config.my.ui.wallpaper}";
      picture-uri-dark = "file://${inputs.assets}/${config.my.ui.wallpaper}";
    };
    "org/gnome/desktop/interface" = {
      clock-show-seconds = true;
      clock-show-weekday = true;
      color-scheme = "prefer-dark";
      enable-hot-corners = true;
      font-hinting = "slight";
      show-battery-percentage = true;
    };
    "org/gnome/shell" = {
      disable-user-extensions = false;
      enabled-extensions = map (e: e.extensionUuid) extensions;
    };
    "org/gnome/shell/extensions/dash-to-dock" = {
      hot-keys = false;
      dock-fixed = false;
      dock-position = "LEFT";
    };
    "org/gnome/desktop/peripherals/mouse" = {
      natural-scroll = false;
    };
    "org/gnome/desktop/peripherals/touchpad" = {
      natural-scroll = false;
    };
    "org/gnome/desktop/wm/preferences" = {
      button-layout = "close,minimize,maximize:appmenu";
      num-workspaces = 4;
    };
  };
}
