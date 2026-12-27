#!/usr/bin/env bash
set -euo pipefail

readonly WINDOW_TITLE="music"

get_music_window_address() {
  hyprctl -j clients |
    jq -r --arg title "$WINDOW_TITLE" '
            first(
                .[]
                | select(
                    .class == "com.mitchellh.ghostty"
                    and (.initialTitle == $title or .title == $title)
                )
                | .address
            ) // empty
        '
}

get_termusic_player() {
  playerctl -l 2>/dev/null | grep -i -m1 termusic || true
}

start_music() {
  local socket="${TMPDIR:-/tmp}/termusic.socket"

  if ! pgrep -u "$UID" -x termusic-server >/dev/null 2>&1; then
    rm -f "$socket"
    nohup termusic-server --backend mpv \
      </dev/null >/dev/null 2>&1 &
  fi

  for ((i = 0; i < 30; i++)); do
    [[ -S "$socket" ]] && break
    sleep 0.1
  done

  if [[ ! -S "$socket" ]]; then
    echo "Termusic server socket was not created: $socket" >&2
    return 1
  fi

  hyprctl dispatch \
    'hl.dsp.exec_cmd("ghostty --gtk-single-instance=false --title=music -e termusic --backend mpv", { workspace = "7 silent" })' \
    >/dev/null

  watch_music </dev/null >/dev/null 2>&1 &
}

watch_music() {
  local i player

  for ((i = 0; i < 80; i++)); do
    [[ -n "$(get_music_window_address)" ]] && break
    sleep 0.1
  done

  for ((i = 0; i < 80; i++)); do
    player="$(get_termusic_player)"

    if [[ -n "$player" ]]; then
      playerctl --player="$player" play >/dev/null 2>&1 || true
      break
    fi

    sleep 0.1
  done

  while [[ -n "$(get_music_window_address)" ]]; do
    sleep 1
  done

  pkill -TERM -u "$UID" -x termusic-server >/dev/null 2>&1 || true
}

close_music() {
  local player address

  player="$(get_termusic_player)"
  if [[ -n "$player" ]]; then
    playerctl --player="$player" stop >/dev/null 2>&1 || true
  fi

  address="$(get_music_window_address)"
  if [[ -n "$address" ]]; then
    hyprctl dispatch \
      "hl.dsp.window.close({ window = 'address:${address}' })" \
      >/dev/null
  fi

  pkill -TERM -u "$UID" -x termusic-server >/dev/null 2>&1 || true
}

if [[ -n "$(get_music_window_address)" ]]; then
  close_music
else
  start_music
fi
