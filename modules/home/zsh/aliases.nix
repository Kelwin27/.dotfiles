{ config, lib, ... }:
let
  flake = "${config.home.homeDirectory}/nixos-config";

  general = {
    c = "clear";
    v = "nvim";
    cd = "z";
    cat = "bat";
    less = "bat";
    man = "batman";
    diff = "delta --diff-so-fancy --side-by-side";
    code = "codium";
    f = "yazi";
    oc = "opencode";
    py = "python";
    pdf = "tdf";
    open = "xdg-open";
    dsize = "du -hs";
    space = "ncdu";
  };

  listing = {
    l = "eza --icons -a --group-directories-first -1";
    ll = "eza --icons -a --group-directories-first -1 --no-user --long --total-size";
    tree = "eza --icons --tree --group-directories-first";
    la = "ls -la";
  };

  nix = {
    cdnix = "cd ${flake} && codium ${flake}";
    ns = "nix-shell --run zsh";
    nd = "rom develop -- --command zsh";
    nb = "rom build";
    nhc = "nh clean all";
    nht = "nh os test";
    nhs = "nh os switch";
    nhu = "nh os switch --update";
  };

  archive = {
    compress = "ouch compress"; # compress FILE... out.zip
    extract = "ouch decompress"; # extract ARCHIVE...
  };

  python = {
    piv = "python -m venv .venv";
    psv = "source .venv/bin/activate";
  };

  # alias name = directory in ${flake}/enviroment
  devShells = {
    web = "web_env";
    csharp = "csharp_env";
  };
  devAliases = lib.mapAttrs (
    _: dir: "cd ${flake}/enviroment/${dir} && rom develop -- --command zsh"
  ) devShells;
in
{
  programs.zsh.shellAliases = general // listing // nix // python // archive // devAliases;
}
