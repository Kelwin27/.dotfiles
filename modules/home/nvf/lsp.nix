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
    nvim-lint.linters.shellcheck.args = [
      "--format"
      "json1"
      "-"
    ];
    config = {
      signs = true;
      underline = true;
      severity_sort = true;
      update_in_insert = false;
      virtual_text = false;
      float = {
        border = "rounded";
        source = "if_many";
      };
    };
  };
}
