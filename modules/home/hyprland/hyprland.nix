{ pkgs, ... }:

{
  home.packages = with pkgs; [
    hyprpicker
    slurp
    wf-recorder
    glib

    adwaita-qt6
  ];
  systemd.user.targets.hyprland-session.Unit.Wants = [
    "xdg-desktop-autostart.target"
  ];
  wayland.windowManager.hyprland = {
    enable = true;
    configType = "lua";
    package = null;
    portalPackage = null;
    systemd.enable = true;
  };
}
