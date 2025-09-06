#!/bin/bash

SELECTION="$(printf "1 - Reboot\n2 - Suspend\n3 - Shutdown\n4 - Log out\n3 - Shutdown" | fuzzel --dmenu -l 4 -p "Power Menu: ")"

case $SELECTION in
	*"Reboot")
		systemctl reboot;;
	*"Suspend")
		systemctl suspend;;
	*"Log out")
		hyprctl dispatch exit > /dev/null;;
	*"Shutdown")
		systemctl poweroff;;
esac
