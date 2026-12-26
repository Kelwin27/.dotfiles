{ ... }:
{
  imports = [
    ./options.nix # history, shell options, plugins
    ./completion.nix # completion styles, fzf-tab
    ./fzf.nix # fzf ** completion
    ./keybinds.nix
    ./aliases.nix
  ];
}
