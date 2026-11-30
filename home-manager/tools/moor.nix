{
  config,
  lib,
  ...
}:
lib.mkIf config.my.tools.enable {
  programs.moor = {
    enable = true;
    options = {
      no-linenumbers = true;
      quit-if-one-screen = true;
    };
  };
}
