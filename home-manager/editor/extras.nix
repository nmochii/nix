{
  config,
  lib,
  pkgs,
  ...
}:
lib.mkIf config.modules.editor.enable {
  home.packages = with pkgs; [
    alejandra # nix
    angular-language-server
    bash-language-server
    docker-compose-language-service
    dockerfile-language-server
    emmet-ls
    # fmt
    gopls
    # lsp
    marksman
    nil
    nixd
    prettier
    pyright
    ruff
    terraform-ls
    tinymist # typst
    typescript-language-server
    vscode-langservers-extracted # web
    yamlfmt
    yaml-language-server
  ];
}
