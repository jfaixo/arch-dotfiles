#!/bin/sh

# Core updates
core_updates="$(checkupdates)"
# AUR updates
aur_updates="$(paru -Qu)"

if [ -z "$core_updates" ]
then
    updates_count=0
    tooltip_text=""
else
    updates_count="$(echo "${core_updates}" | wc -l)"
    tooltip_text="${core_updates}\n"
fi

if [ -z "$aur_updates" ]
then
    aur_updates_count=0
else
    tooltip_text="${tooltip_text}${aur_updates}"
    aur_updates_count="$(echo "$aur_updates" | wc -l)"
fi

updates_count=$((updates_count + aur_updates_count))

if [ ${updates_count} -eq 0 ]
then
    tooltip="No updates available"
    echo "{\"text\":\"0 update\", \"tooltip\":\"The system is fully up to date\"}"
    exit 0
fi

if (( ${updates_count} > 20 ))
then
    tooltip="$(echo "$tooltip_text" | head -n 20 | sed -z 's/\n/\\n/g')"
    tooltip+='...'
    text="${updates_count} updates"
elif (( ${updates_count} > 1 ))
then
    tooltip="$(echo "$tooltip_text" | sed -z 's/\n/\\n/g')"
    tooltip=${tooltip::-2}
    text="${updates_count} updates"
else
    tooltip="$(echo "$tooltip_text " | sed -z 's/\n/\\n/g')"
    tooltip=${tooltip::-2}
    text="${updates_count} update"
fi

echo "{\"text\":\""$text"\", \"tooltip\":\""$tooltip"\"}"
exit 0
