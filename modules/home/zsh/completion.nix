{ config, lib, ... }:
let
  # Preview for fzf-tab
  preview = ''
    if [[ -d $realpath ]]; then
      eza --icons -a --group-directories-first -1 --color=always $realpath
    elif [[ $(file --mime-type -b $realpath) == image/* ]]; then
      echo "🖼️ Image: $(basename $realpath)"
      echo "Size: $(du -h $realpath | cut -f1)"
      file $realpath
    else
      bat -n --color=always --line-range :100 $realpath
    fi'';

  # context -> { style = value; }
  styles = {
    ":completion:*" = {
      completer = [
        "_extensions"
        "_complete"
        "_approximate"
      ];
      use-cache = "on";
      cache-path = "${config.xdg.cacheHome}/zsh/.zcompcache";
      complete = "true";
      complete-options = "true";
      matcher-list = [
        "m:{a-zA-Z}={A-Za-z}"
        "r:|[._-]=* r:|=*"
        "l:|=* r:|=*"
      ];
      keep-prefix = "true";
      menu = "select";
      list-grouped = "false";
      list-separator = "";
      group-name = "";
      verbose = "yes";
      special-dirs = "true";
      squeeze-slashes = "true";
      sort = "false";
      file-sort = "modification";
    };

    # Messages
    ":completion:*:matches".group = "yes";
    ":completion:*:warnings".format = "%F{red}%B-- No match for: %d --%b%f";
    ":completion:*:messages".format = "%d";
    ":completion:*:corrections".format = "%B%d (errors: %e)%b";
    ":completion:*:descriptions".format = "[%d]";

    # Directories
    ":completion:*:*:cd:*".tag-order = [
      "local-directories"
      "directory-stack"
      "path-directories"
    ];
    ":completion:*:*:cd:*:directory-stack".menu = [
      "yes"
      "select"
    ];
    ":completion:*:-tilde-:*".group-order = [
      "named-directories"
      "path-directories"
      "users"
      "expand"
    ];
    ":completion:*:*:-command-:*:*".group-order = [
      "aliases"
      "builtins"
      "functions"
      "commands"
    ];

    # Sort
    ":completion:*:git-checkout:*".sort = "false";
    ":completion:*:eza".sort = "false";
    ":completion:complete:*:options".sort = "false";
    ":completion:files".sort = "false";

    # fzf-tab
    ":fzf-tab:*" = {
      use-fzf-default-opts = "yes";
      fzf-command = "fzf";
      fzf-pad = "4";
      fzf-min-height = "100";
      switch-group = [
        ","
        "."
      ];
    };
    ":fzf-tab:complete:*:*".fzf-preview = preview;
    ":fzf-tab:complete:kill:argument-rest" = {
      fzf-preview = "ps --pid=$word -o cmd --no-headers -w -w";
      fzf-flags = "--preview-window=down:3:wrap";
    };
  };

  mkStyles =
    context: attrs:
    lib.mapAttrsToList (
      style: value:
      "zstyle ${lib.escapeShellArg context} ${style} ${lib.escapeShellArgs (lib.toList value)}"
    ) attrs;
in
{
  programs.zsh = {
    # compinit is already run by /etc/zshrc (programs.zsh.enable in NixOS)
    completionInit = "";

    initContent = ''
      _comp_options+=(globdots)
      zstyle ':completion:*' list-colors ''${(s.:.)LS_COLORS}
      ${lib.concatLines (lib.flatten (lib.mapAttrsToList mkStyles styles))}
    '';
  };
}
