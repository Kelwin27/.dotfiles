{ ... }:
let
  browser = "zen-beta";
  pdf = "org.gnome.Papers";

  wr = match: effect: { inherit match; } // effect;
  floatOn = match: wr match { float = true; };

  opaqueOpacity = "1.0 override 1.0 override";
in
{
  wayland.windowManager.hyprland.settings = {
    window_rule = [
      (wr { float = true; } { border_size = 0; })
      (floatOn { class = "^(imv)$"; })
      (floatOn { class = "^(mpv)$"; })
      (floatOn { title = "^(Transmission)$"; })
      (wr { title = "^(Picture-in-Picture)$"; } {
        float = true;
        opacity = opaqueOpacity;
        pin = true;
      })
      (wr { title = "^(.*imv.*)$"; } { opacity = opaqueOpacity; })
      (wr { title = "^(.*mpv.*)$"; } { opacity = opaqueOpacity; })
      (wr { class = "^(${browser})$"; } { opacity = opaqueOpacity; })
      (wr { class = "^(${browser})$"; } { workspace = "1"; })
      (wr { class = "^(codium)$"; } { workspace = "3"; })
      (wr { class = "^(${pdf})$"; } { workspace = "4"; })
      # (wr { class = "^(vesktop)$"; } { workspace = "10"; })
      (wr { class = "^(mpv)$"; } { idle_inhibit = "focus"; })
      (wr { class = "^(${browser})$"; } { idle_inhibit = "fullscreen"; })
      (wr { class = "^(zenity)$"; } {
        float = true;
        size = "850 500";
      })
      (floatOn { class = "^(org.gnome.FileRoller)$"; })
      (floatOn { class = "^(com.saivert.pwvucontrol)$"; })
      (floatOn { class = "^(file_progress)$"; })
      (floatOn { class = "^(confirm)$"; })
      (floatOn { class = "^(dialog)$"; })
      (floatOn { class = "^(download)$"; })
      (floatOn { class = "^(notification)$"; })
      (floatOn { class = "^(error)$"; })
      (floatOn { class = "^(confirmreset)$"; })
      (floatOn { title = "^(Open File)$"; })
      (floatOn { title = "^(File Upload)$"; })
      (floatOn { title = "^(branchdialog)$"; })
      (floatOn { title = "^(Confirm to replace files)$"; })
      (floatOn { title = "^(File Operation Progress)$"; })

      (wr {
        float = false;
        workspace = "w[t1]";
      } { border_size = 0; })
      (wr {
        float = false;
        workspace = "w[tg1]";
      } { border_size = 0; })
      (wr {
        float = false;
        workspace = "f[1]";
      } { border_size = 0; })
      (wr
        {
          class = "^$";
          title = "^$";
        }
        {
          opaque = true;
          no_shadow = true;
          no_blur = true;
        }
      )
    ];

    workspace_rule = [
      {
        workspace = "w[t1]";
        gaps_out = 6;
        gaps_in = 0;
      }
      {
        workspace = "w[tg1]";
        gaps_out = 0;
        gaps_in = 0;
      }
      {
        workspace = "f[1]";
        gaps_out = 0;
        gaps_in = 0;
      }
    ];
  };
}
