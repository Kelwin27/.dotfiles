{
  languages = {
    go = {
      enable = true;
      dap.enable = true;
      format.enable = true;
      lsp.enable = true;
      treesitter.enable = true;
    };

    bash = {
      enable = true;
      extraDiagnostics.enable = true;
      format.enable = true;
      lsp.enable = true;
      treesitter.enable = true;
    };

    css = {
      enable = true;
      lsp.enable = true;
      treesitter.enable = true;
      format.enable = false;
    };

    html = {
      enable = true;
      lsp.servers = [ "emmet-ls" ];
      treesitter.enable = true;
      treesitter.autotagHtml = true;
    };

    lua = {
      enable = true;
      lsp.enable = true;
      extensions.lazydev.enable = true;
      treesitter.enable = true;
    };

    markdown = {
      enable = true;
      lsp.enable = true;
      lsp.servers = [ "markdown-oxide" ];
      treesitter.enable = true;
    };

    nix = {
      enable = true;
      extraDiagnostics.enable = true;
      lsp.enable = true;
      lsp.servers = [ "nixd" ];
      treesitter.enable = true;
    };

    python = {
      enable = true;
      dap.enable = true;
      format.enable = true;
      lsp.enable = true;
      lsp.servers = [ "pyright" ];
      treesitter.enable = true;
    };

    rust = {
      enable = true;
      lsp.enable = true; # rust-analyzer (provided by nvf)
      treesitter.enable = true;
      format.enable = false; # formatting via rust-analyzer/LSP
      dap.enable = false; # avoids pulling codelldb/lldb
    };

    toml = {
      enable = true;
      lsp.enable = true; # taplo
      treesitter.enable = true;
      format.enable = false; # formatting via LSP (formatOnSave is already enabled)
      extraDiagnostics.enable = false;
    };

    #scala = {
    #  enable = true;
    #  lsp.enable = true;
    #  treesitter.enable = true;
    #};

    typescript = {
      enable = true;
      extensions.ts-error-translator.enable = true;
      extraDiagnostics.enable = false; # refers to vim/nvim-lint/linters
      format.enable = false;
      lsp.enable = true;
      treesitter.enable = true;
    };

    typst = {
      enable = true;
      extensions.typst-preview-nvim.enable = true;
      format.enable = true;
      lsp.enable = true;
      treesitter.enable = true;
    };

    csharp = {
      enable = true;
      lsp.enable = false;
      treesitter.enable = true;
    };
  };
}
