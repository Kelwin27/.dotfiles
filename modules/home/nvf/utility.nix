{
  binds.whichKey.enable = true;
  git.gitsigns.enable = true;
  projects.project-nvim = {
    enable = true;
    setupOpts = {
      manual_mode = false;
      detection_methods = [ "pattern" ];
      patterns = [
        ".git"
        "flake.nix"
        "Cargo.toml"
        "go.mod"
        "pyproject.toml"
        "package.json"
        "Makefile"
      ];
    };
  };
  utility = {
    icon-picker.enable = true;
    surround.enable = true;
    diffview-nvim.enable = true;
  };
}
