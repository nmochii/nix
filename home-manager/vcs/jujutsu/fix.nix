# `jj fix` formats the files changed in every mutable commit up to @ (the whole stack).
# Store paths, so it works on hosts without the editor module.
{ pkgs, ... }: {
  programs.jujutsu.settings.fix.tools = {
    nixfmt = {
      command = [
        "${pkgs.nixfmt}/bin/nixfmt"
        "-"
      ];
      patterns = [ "glob:'**/*.nix'" ];
    };
    ruff = {
      command = [
        "${pkgs.ruff}/bin/ruff"
        "format"
        "--stdin-filename=$path"
        "-"
      ];
      patterns = [ "glob:'**/*.py'" ];
    };
    yamlfmt = {
      command = [
        "${pkgs.yamlfmt}/bin/yamlfmt"
        "-"
      ];
      patterns = [ "glob:'**/*.{yaml,yml}'" ];
    };
    prettier = {
      command = [
        "${pkgs.prettier}/bin/prettier"
        "--stdin-filepath=$path"
      ];
      patterns = [ "glob:'**/*.{js,jsx,ts,tsx,html,css,scss}'" ];
    };
  };
}
