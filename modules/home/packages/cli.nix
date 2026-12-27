{ pkgs, ... }:
{
  home.packages = with pkgs; [
    ## Better core utils
    duf # disk information
    eza # ls replacement
    fd # find replacement
    gping # ping with a graph

    hexyl # hex viewer
    man-pages # extra man pages
    ncdu # disk space
    ripgrep # grep replacement

    ## Tools / useful cli
    asciinema # terminal demo
    asciinema-agg # terminal demo in gif
    binsider # binary analizer
    bitwise # cli tool for bit / hex manipulation
    broot # tree files view
    caligula # User-friendly, lightweight TUI for disk imaging
    hyperfine # benchmarking tool
    pastel # cli to manipulate colors
    rom # nix build monitor

    tdf # cli pdf viewer
    tokei # project line counter

    woomer # zoom monitor

    ## TUI
    epy # ebook reader
    gtt # google translate TUI

    ttyper # cli typing test
    yazi # terminal file manager, replaces nemo and superfile

    ## Monitoring
    onefetch # fetch utility for git repo
    tcpdump # network packet analyzer/sniffer
    nmap # network discovery and security scanner
    # wavemon                           # monitoring for wireless network devices

    ## Fun / screensaver
    asciiquarium-transparent
    cbonsai
    cmatrix
    countryfetch
    cowsay
    figlet
    fortune
    lavat
    lolcat
    pipes
    sl
    tty-clock

    ## Multimedia
    imv
    lowfi
    mpv # wrapped player (binary cache hit)
    termusic # music player
    viu # pictures in fzf

    ## Utilities
    entr # perform action when file change
    ffmpeg
    gifsicle # gif optimizer, used by record.sh
    file # Show file information
    jq # JSON processor
    killall
    libnotify
    openssl
    playerctl # controller for media players
    ouch # compress / extract any archive
    wl-clipboard # clipboard utils for wayland (wl-copy, wl-paste)
    xdg-utils
  ];
}
