#!/bin/bash
# ~/.config/i3/trackpoint_setup.sh

# Wait for touchpad to appear before disabling
# while ! xinput list | grep -q "SynPS/2 Synaptics TouchPad"; do
#     sleep 0.2
# done

# Disable touchpad
# xinput set-prop "SynPS/2 Synaptics TouchPad" "Device Enabled" 0

# Disable trackpoint acceleration
xinput set-prop "TPPS/2 Elan TrackPoint" "libinput Accel Profile Enabled" 0 1 0

