#!/bin/bash

ID="$1"
ACTION="$2"

# Apply volume change
case "$ACTION" in
    +5%) pactl set-sink-volume @DEFAULT_SINK@ +5% ;;
    -5%) pactl set-sink-volume @DEFAULT_SINK@ -5% ;;
    toggle) pactl set-sink-mute @DEFAULT_SINK@ toggle ;;
esac

# Get the first channel's volume
VOL=$(pactl get-sink-volume @DEFAULT_SINK@ | awk -F'/' 'NR==1{gsub(/%/,"",$2); print $2+0}')

# Clamp to 0–100
(( VOL>100 )) && VOL=100
(( VOL<0 )) && VOL=0

# Send a notification, replacing the previous one
notify-send -u low -r "$ID" "Volume" "${VOL}%"

