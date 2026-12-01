{ pkgs, ... }:
{
  services.pulseaudio.enable = false;
  services.pipewire = {
    enable = true;
    alsa.enable = true;
    alsa.support32Bit = true;
    pulse.enable = true;
    # audio.enable = true;
    # lowLatency.enable = true;
  };
  hardware.alsa.enablePersistence = true;

  # JACK: jack.enable deprecated (глобальный LD_LIBRARY_PATH); используем pw-jack wrapper точечно.
  environment.systemPackages = [ pkgs.pipewire.jack ];
}
