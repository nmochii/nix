{
  config,
  lib,
  pkgs,
  ...
}:
{
  imports = [
    ./firefox.nix
  ];

  config = lib.mkIf config.my.ui.enable {
    programs.mpv.enable = true;

    # Writes ~/.config/mimeapps.list (a pre-existing one blocks activation: move it away first).
    xdg.mimeApps = {
      enable = true;
      defaultApplications =
        let
          browser = [ "firefox.desktop" ];
          player = [ "mpv.desktop" ];
        in
        lib.genAttrs [
          "text/html"
          "x-scheme-handler/http"
          "x-scheme-handler/https"
          "x-scheme-handler/about"
          "x-scheme-handler/unknown"
          "application/pdf"
        ] (_: browser)
        // lib.genAttrs [
          "video/mp4"
          "video/x-matroska"
          "video/webm"
          "video/quicktime"
          "audio/mpeg"
          "audio/flac"
          "audio/ogg"
        ] (_: player);
    };
    home.packages = with pkgs; [
      libreoffice-qt
      wl-clipboard
    ];
  };
}
