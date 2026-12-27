{ pkgs, ... }:
{
  home.packages = with pkgs; [
    ## Multimedia
    #gimp
    #obs-studio
    pwvucontrol

    ##Torrent
    transmission_4-gtk

    ## Utility
    gnome-disk-utility
    papers # pdf reader
  ];
}
