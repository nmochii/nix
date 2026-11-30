# Check-only home config: every `my.*` choice the real hosts don't make, so
# `nix flake check` catches combinations that no host evaluates.
{ lib, ... }: {
  home.stateVersion = "25.05";
  my = {
    editor = {
      enable = true;
      program = lib.mkForce "hx";
    };
    shell = {
      enable = true;
      program = lib.mkForce "nu";
    };
    vcs = {
      enable = true;
      program = lib.mkForce "git";
    };
    tools.enable = true;
    terminal = {
      enable = true;
      program = "kitty";
    };
    ui = {
      enable = true;
      interface = "niri";
      wallpaper = "wallpaper.jpg";
      cursorTheme = "Yaru";
      theme = "Yaru-dark";
    };
  };
}
