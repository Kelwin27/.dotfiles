{ pkgs, ... }:
{
  treesitter = {
    addDefaultGrammars = false;
    fold = true;
    context.enable = true;

    grammars = with pkgs.vimPlugins.nvim-treesitter.builtGrammars; [
      json
      yaml
      dockerfile
      sql
    ];
  };
}
