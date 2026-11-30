{
  config,
  lib,
  inputs,
  ...
}:
{
  imports = [
    inputs.goed.homeManagerModules.default
  ];

  config = lib.mkIf (config.my.editor.enable && config.my.editor.program == "goed") {
    programs.goed = {
      enable = true;
      extensions.music.enable = true;

      files.config = {
        editor = {
          soft_wrap = false;
          whitespace = "tab,newline";
        };
        watch.debounce = "1s";
        syntax.debounce = "200ms";
        format.on_save = true;
      };

      files.mpv = {
        open.associations."*.mp4" = "mpv";
        recipe.mpv = {
          title = "Play in mpv";
          mode = "tool";
          ui = "none";
          requires = [ "mpv" ];
          command = [
            "mpv"
            "\${file}"
          ];
        };
      };
    };
  };
}
