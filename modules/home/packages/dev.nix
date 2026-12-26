{ pkgs, ... }:
{
  home.packages = with pkgs; [
    ## Lsp
    nixd # nix lsp

    ## formating
    shfmt
    shellcheck
    treefmt
    nixfmt

    ## Python
    python3
    uv
    ruff
    pyright

    ## Node
    bun

    #Go
    go
    gopls # mcp for opencode

    # Vibe Coding
    ast-grep
    yq-go
    difftastic

    ## Rust toolchain (nixpkgs; includes wasm32-unknown-unknown std target)
    rustc
    cargo
    rustfmt
    clippy
    lld # wasm linker (nixpkgs rustc is built with --disable-lld)

    gcc # linker (cc) for native cargo builds
    pkg-config # for crates with native C dependencies

    ## Browser WASM (JS interop)
    wasm-pack # build Rust -> wasm + JS bindings for browser
  ];
}
