#!/usr/bin/env bash

hyprctl dispatch 'hl.dsp.window.float({ action = "toggle" })' > /dev/null

if [[ "$(hyprctl activewindow -j | jq .floating)" == "true" ]]; then
    hyprctl dispatch 'hl.dsp.window.resize({ x = 1111, y = 700, relative = false })' > /dev/null
    hyprctl dispatch 'hl.dsp.window.center()' > /dev/null
fi
