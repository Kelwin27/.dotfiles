{
  languages = {
    enableTreesitter = true;

    go = {
      enable = true;
      format.enable = true;
    };

    bash = {
      enable = true;
      format.enable = true;
      extraDiagnostics.enable = true;
    };

    css = {
      enable = true;
      format.enable = false;
    };

    html = {
      enable = true;
      lsp.servers = [ "emmet-ls" ];
      treesitter.autotagHtml = true;
    };

    lua = {
      enable = true;
      extensions.lazydev.enable = true;
    };

    markdown = {
      enable = true;
      lsp.servers = [ "markdown-oxide" ];
    };

    nix = {
      enable = true;
      lsp.servers = [ "nixd" ];
      extraDiagnostics.enable = true;
      extraDiagnostics.types = [ "statix" ];
    };

    python = {
      enable = true;
      lsp.servers = [ "pyright" ];
      format.enable = true;
    };

    rust = {
      enable = true;
      format.enable = false;
    };

    toml = {
      enable = true;
      format.enable = false;
      extraDiagnostics.enable = false;
    };

    typescript = {
      enable = true;
      extensions.ts-error-translator.enable = true;
      format.enable = false;
      extraDiagnostics.enable = false;
    };
    tsx = {
      enable = true;
      format.enable = false;
    };
  };
}
