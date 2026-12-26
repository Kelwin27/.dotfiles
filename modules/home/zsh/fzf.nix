{ ... }:
let
  fd = "fd --hidden --exclude .git";
  treePreview = "eza --tree --color=always {} | head -200";
  filePreview = "if [ -d {} ]; then ${treePreview}; else bat -n --color=always --line-range :100 {}; fi";
in
{
  # Custom "**<Tab>" completion
  programs.zsh.initContent = ''
    _fzf_compgen_path() {
      ${fd} . "$1"
    }

    _fzf_compgen_dir() {
      ${fd} --type=d . "$1"
    }

    _fzf_comprun() {
      local command=$1
      shift

      case "$command" in
        cd) fzf --preview '${treePreview}' "$@" ;;
        *)  fzf --preview '${filePreview}' "$@" ;;
      esac
    }
  '';
}
