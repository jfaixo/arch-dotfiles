#!/usr/bin/env bash

TARGET=$1
OTHER_SCREEN=$(($1 + 5))
CURRENT_MONITOR=$(hyprctl -j activeworkspace | jq -r '.monitor')

hyprctl dispatch focusmonitor DP-1
sleep 0.05
hyprctl dispatch workspace $TARGET
hyprctl dispatch moveworkspacetomonitor $TARGET DP-1
hyprctl dispatch focusmonitor DP-2
sleep 0.05
hyprctl dispatch workspace $OTHER_SCREEN
hyprctl dispatch moveworkspacetomonitor $OTHER_SCREEN DP-2
hyprctl dispatch focusmonitor $CURRENT_MONITOR