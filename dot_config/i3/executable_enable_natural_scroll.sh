#!/usr/bin/env bash

# Find the touchpad device name (first match with "TouchPad")
TOUCHPAD=$(xinput list --name-only | grep -i "TouchPad" | head -n 1)

if [ -n "$TOUCHPAD" ]; then
    PROP_ID=$(xinput list-props "$TOUCHPAD" | grep -i "Natural Scrolling Enabled (" | awk -F'[()]' '{print $2}')
    if [ -n "$PROP_ID" ]; then
        xinput set-prop "$TOUCHPAD" "$PROP_ID" 1
    fi
fi

