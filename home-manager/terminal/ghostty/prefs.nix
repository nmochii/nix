{ config, ... }: {
  programs.ghostty.settings = {
    font-family = config.my.terminal.font.name;
    font-size = config.my.terminal.font.size;
    maximize = true;
    window-decoration = false;
    theme = "Solarized Dark Higher Contrast";
    command = config.my.shell.program;
    mouse-hide-while-typing = true;
    mouse-scroll-multiplier = 3;
    background-opacity = 0.96;
    unfocused-split-opacity = 0.70;
    tab-inherit-working-directory = false;
    # Installs ghostty terminfo on ssh targets, falls back to xterm-256color.
    shell-integration-features = "ssh-terminfo,ssh-env";
  };
}
