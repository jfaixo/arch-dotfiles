#!/usr/bin/env bash

PRIMARY_SCREEN=$1
SECONDARY_SCREEN=$(($1 + 5))
TERTIARY_SCREEN=$(($1 + 10))
CURRENT_MONITOR=$(hyprctl -j activeworkspace | jq -r '.monitor')

if [ "$CURRENT_MONITOR" = "DP-1" ]; then
    TARGET_WORKSPACE="$PRIMARY_SCREEN"
elif [ "$CURRENT_MONITOR" = "DP-2" ]; then
    TARGET_WORKSPACE="$SECONDARY_SCREEN"
else
    TARGET_WORKSPACE="$TERTIARY_SCREEN"
fi

hyprctl dispatch "hl.dsp.window.move({ workspace = $TARGET_WORKSPACE, follow = false })"
