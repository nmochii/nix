{
  home.stateVersion = "25.05";

  my = {
    editor.enable = true;
    shell.enable = true;
    tools = {
      enable = true;
      extras.enable = true;
    };
    terminal = {
      enable = true;
      program = "ghostty"; # ghostty | kitty
    };
    ui = {
      enable = true;
      interface = "gnome"; # niri (dms) | gnome
      wallpaper = "wallpaper.jpg";
      cursorTheme = "Yaru";
      theme = "Yaru-dark";
    };
    vcs.enable = true;
    work.olfeo.enable = true;
  };

  targets.genericLinux = {
    enable = true;
    # Mesa from our nixpkgs in /run/opengl-driver (Intel GPU). After a Mesa
    # update, activation prints a `sudo …/non-nixos-gpu-setup` to re-run.
    gpu.enable = true;
  };
  xdg.mime.enable = true;
}
