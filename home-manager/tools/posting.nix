{
  config,
  lib,
  ...
}:
lib.mkIf (config.my.tools.enable && config.my.tools.extras.enable) {
  programs.posting = {
    enable = true;
    settings = {
      theme = "textual-dark";
    };
  };
}
