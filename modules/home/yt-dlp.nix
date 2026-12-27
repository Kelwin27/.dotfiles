{ ... }:
{
  # NoDPI runs as a local HTTP CONNECT proxy (nodpi.service, 127.0.0.1:8881).
  programs.yt-dlp = {
    enable = true;
    settings.proxy = "http://127.0.0.1:8881";
  };
}
