#!/usr/bin/env bash
set -euo pipefail

readonly nodpi_proxy="http://127.0.0.1:8881"
declare -A stations=(
  [girl]="https://www.youtube.com/live/rFZHOHl-L8A"
  # [synth]="https://..."
  # [jazz]="https://..."
)
readonly default_station="girl"
readonly marker="--title=lofi-radio:"
readonly pattern="--title=lofi-[r]adio:"

usage() {
  echo "lofi              включить или выключить станцию по умолчанию"
  echo "lofi -s NAME      включить станцию NAME (повторно - выключить)"
  echo "lofi -l           список станций"
  echo "lofi -x           выключить"
}

current_station() {
  local line
  line="$(pgrep -af -- "$pattern" || true)"
  if [[ "$line" =~ --title=lofi-radio:([^[:space:]]+) ]]; then
    echo "${BASH_REMATCH[1]}"
  fi
}

stop() {
  pkill -f -- "$pattern" || true
}

station=""
while getopts "s:lxh" opt; do
  case "$opt" in
  s) station="$OPTARG" ;;
  l)
    printf '%s\n' "${!stations[@]}" | sort; exit 0
    ;;
  x)
    stop; exit 0
    ;;
  h)
    usage; exit 0
    ;;
  *)
    usage >&2; exit 1
    ;;
  esac
done

playing="$(current_station)"

if [[ -z "$station" ]]; then
  if [[ -n "$playing" ]]; then
    stop
    exit 0
  fi
  station="$default_station"
fi

if [[ -z "${stations[$station]:-}" ]]; then
  echo "Нет станции '$station'. Список: lofi -l" >&2
  exit 1
fi

stop
[[ "$playing" == "$station" ]] && exit 0

runbg mpv --no-video \
  --http-proxy="$nodpi_proxy" \
  --ytdl-raw-options="proxy=$nodpi_proxy" \
  "${marker}${station}" "${stations[$station]}"
