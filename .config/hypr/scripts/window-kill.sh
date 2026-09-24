#!/usr/bin/env bash

ACTIVE_WINDOW="$(hyprctl activewindow -j | jq -r ".class")"
if [ $ACTIVE_WINDOW = "steam" ] || [ $ACTIVE_WINDOW = "Bitwarden" ]; then
    xdotool getactivewindow windowunmap
else
    hyprctl dispatch "hl.dsp.window.close()"
fi
