{ lib, ... }:
{
  autocmds = [
    {
      event = [
        "BufEnter"
        "InsertLeave"
        "TextChanged"
      ];
      callback = lib.generators.mkLuaInline "function(args) nvf_lint(args.buf) end";
    }
    {
      event = [ "CursorHold" ];
      callback = lib.generators.mkLuaInline ''
        function()
          vim.diagnostic.open_float({ scope = "cursor", focus = false })
        end
      '';
    }
  ];
}
