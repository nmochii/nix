{
  config,
  lib,
  pkgs,
  ...
}:
lib.mkIf config.my.work.olfeo.enable {
  xdg.configFile."yamlfmt/.yamlfmt".text = ''
    formatter:
      retain_line_breaks: true
      indentless_arrays: true
  '';
  xdg.configFile."ruff/pyproject.toml".source = (pkgs.formats.toml { }).generate "ruff-pyproject" {
    tool.ruff = {
      line-length = 100;
      target-version = "py311";
    };
  };

  age.identityPaths = [
    "${config.my.user.SSoT}/secrets/olfeo.age.txt"
  ];
}
