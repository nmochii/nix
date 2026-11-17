{
  config,
  lib,
  ...
}: {
  imports = [];

  config = lib.mkIf config.modules.editor.enable {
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
          command = ["mpv" "\${file}"];
        };
      };
    };
  };
}
