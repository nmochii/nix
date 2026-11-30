{ lib, ... }: {
  programs.helix = {
    languages.language-server = {
      ruff = {
        command = "ruff";
        args = [ "server" ];
      };
      pyright = {
        command = "pyright-langserver";
        args = [ "--stdio" ];
        config.python.analysis = {
          autoImportCompletions = true;
        };
      };
      emmet-ls = {
        command = "emmet-ls";
        args = [ "--stdio" ];
      };
      yaml-language-server.config.yaml = {
        completion = true;
        validation = true;
        hover = true;
        schemas = {
          kubernetes = [
            "*deployment*"
            "*service*"
            "*svc*"
            "*configmap*"
            "*secret*"
            "*pod*"
            "*namespace*"
            "*ingress*"
            "*egress*"
            "*volume*"
            "*pv*"
            "*pvc*"
            "*kube*"
          ];
        };
      };
    };
    languages.language = [
      {
        name = "nix";
        formatter.command = "nixfmt";
        auto-format = true;
      }
      {
        name = "go";
        auto-format = true;
      }
      {
        name = "python";
        auto-format = true;
        language-servers = [
          "ruff"
          "pyright"
        ];
      }
      {
        name = "yaml";
        file-types = [
          "yaml"
          "yml"
        ];
        language-servers = [ "yaml-language-server" ];
      }
    ]
    # prettier picks the parser from the file name; format on demand (`:fmt`).
    ++
      map
        (
          name:
          {
            inherit name;
            auto-format = false;
            formatter = {
              command = "prettier";
              args = [
                "--stdin-filepath"
                "%{buffer_name}"
              ];
            };
          }
          // lib.optionalAttrs (name == "html") {
            language-servers = [
              "vscode-html-language-server"
              "emmet-ls"
            ];
          }
        )
        [
          "html"
          "css"
          "scss"
          "javascript"
          "jsx"
          "typescript"
          "tsx"
          "json"
          "markdown"
        ];
  };
}
