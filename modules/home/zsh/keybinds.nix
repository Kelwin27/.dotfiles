{ lib, ... }:
let
  # key = widget
  bindings = {
    "^[[A" = "up-line-or-beginning-search"; # Up
    "^[[B" = "down-line-or-beginning-search"; # Down
    "^[[1;5C" = "forward-word"; # Ctrl+Right
    "^[[1;5D" = "backward-word"; # Ctrl+Left
    "^[[3;5~" = "kill-word"; # Ctrl+Delete
    "^W" = "my-backward-delete-word"; # Ctrl+W
    "^X^E" = "edit-command-line"; # Ctrl+X Ctrl+E
    "^[w" = "kill-region"; # Alt+W
    "^[m" = "copy-prev-shell-word"; # Alt+M
    " " = "magic-space";
  };

  # key = text typed into the command line
  textBindings = {
    "^[l" = "ls\\n"; # Alt+L
  };

  # functions from zsh that must be loaded and registered before binding
  zshWidgets = [
    "up-line-or-beginning-search"
    "down-line-or-beginning-search"
    "edit-command-line"
  ];

  # keys that depend on the terminal: terminfo name = widget
  terminfoBindings = {
    kpp = "up-line-or-history"; # PageUp
    knp = "down-line-or-history"; # PageDown
    kcuu1 = "up-line-or-beginning-search";
    kcud1 = "down-line-or-beginning-search";
  };

  bind = key: widget: "bindkey ${lib.escapeShellArg key} ${widget}";
  bindText = key: text: "bindkey -s ${lib.escapeShellArg key} ${lib.escapeShellArg text}";
  loadWidget = name: "autoload -U ${name} && zle -N ${name}";
  bindTerminfo =
    name: widget: ''[[ -n "''${terminfo[${name}]}" ]] && bindkey "''${terminfo[${name}]}" ${widget}'';
in
{
  programs.zsh = {
    defaultKeymap = "emacs";

    initContent = ''
      WORDCHARS='~!#$%^&*(){}[]<>?.+;-'

      ""{back,for}ward-word() WORDCHARS=$MOTION_WORDCHARS zle .$WIDGET
      zle -N backward-word
      zle -N forward-word

      # Ctrl+W stops at : / . -
      my-backward-delete-word() {
        local WORDCHARS=''${WORDCHARS//[:\/.-]}
        zle backward-delete-word
      }
      zle -N my-backward-delete-word

      ${lib.concatLines (map loadWidget zshWidgets)}
      ${lib.concatLines (lib.mapAttrsToList bind bindings)}
      ${lib.concatLines (lib.mapAttrsToList bindTerminfo terminfoBindings)}
      ${lib.concatLines (lib.mapAttrsToList bindText textBindings)}
    '';
  };
}
