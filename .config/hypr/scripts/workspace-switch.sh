#!/usr/bin/env bash

TARGET=$1
SECONDARY_SCREEN=$(($1 + 5))
TERTIARY_SCREEN=11 # Hard coded for fixed workspace $(($1 + 10))
CURRENT_MONITOR=$(hyprctl -j activeworkspace | jq -r '.monitor')

hyprctl eval "hl.dispatch(hl.dsp.workspace.move({ workspace = $TARGET, monitor = 'DP-1' })); hl.dispatch(hl.dsp.focus({ workspace = $TARGET }))"
hyprctl eval "hl.dispatch(hl.dsp.workspace.move({ workspace = $SECONDARY_SCREEN, monitor = 'DP-2' })); hl.dispatch(hl.dsp.focus({ workspace = $SECONDARY_SCREEN }))"
hyprctl eval "hl.dispatch(hl.dsp.workspace.move({ workspace = $TERTIARY_SCREEN, monitor = 'DP-3' })); hl.dispatch(hl.dsp.focus({ workspace = $TERTIARY_SCREEN }))"
