#!/usr/bin/env bash

# Shows the live keybinds in a zenity window. The labels come from the
# description field set in hyprland/binds.nix.

set -euo pipefail

if ! binds=$(hyprctl binds -j 2>/dev/null); then
  zenity --error --title="Keybinds" --text="hyprctl cannot reach Hyprland"
  exit 1
fi

# modmask: 64 SUPER, 1 SHIFT, 4 CTRL, 8 ALT
jq -r '
    def has_bit($bit): ((.modmask / $bit) | floor) % 2 == 1;
    def combo:
        [ (if has_bit(64) then "SUPER" else empty end),
          (if has_bit(1)  then "SHIFT" else empty end),
          (if has_bit(4)  then "CTRL"  else empty end),
          (if has_bit(8)  then "ALT"   else empty end),
          .key
        ] | join(" + ");
    def pad($n): . + (" " * ([$n - length, 1] | max));

    # several actions on the same key are merged into one line
    reduce .[] as $b ([];
        ($b | combo) as $k
        | (if $b.description != "" then $b.description else $b.dispatcher end) as $d
        | (map(.key) | index($k)) as $i
        | if $i == null then . + [{key: $k, text: $d}]
          else .[$i].text += "; " + $d
          end)
    | .[] | (.key | pad(28)) + .text
' <<<"$binds" |
  zenity --text-info --title="Keybinds" --width=900 --height=800 --font="monospace 10"
