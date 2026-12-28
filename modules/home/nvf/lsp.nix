{
  lsp = {
    enable = true;
    formatOnSave = true;

    lspconfig.enable = true;
    nvim-docs-view.enable = true;
    trouble.enable = true;
    presets.tailwindcss-language-server.enable = true;
  };
  diagnostics = {
    enable = true;
    config = {
      signs = true;
      underline = true;
      severity_sort = true;
      update_in_insert = false;
      virtual_text = {
        spacing = 2;
        prefix = "●";
      };
      float = {
        border = "rounded";
        source = "if_many";
      };
    };
  };
}
