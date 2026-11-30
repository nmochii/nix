{
  config,
  lib,
  pkgs,
  ...
}:
lib.mkIf config.my.editor.enable {
  home.packages = with pkgs; [
    # lsp
    angular-language-server
    bash-language-server
    docker-compose-language-service
    dockerfile-language-server
    emmet-ls
    gopls
    marksman
    nil
    pyright
    ruff
    terraform-ls
    tinymist # typst
    typescript-language-server
    vscode-langservers-extracted # web
    yaml-language-server
    # fmt
    nixfmt # nix
    prettier
    yamlfmt
  ];
}
