#!/bin/bash

for device in /sys/class/backlight/*; do
    [ -e "$device/brightness" ] || continue

    name=$(basename "$device")
    current=$(cat "$device/brightness")
    maximum=$(cat "$device/max_brightness")

    percent=$((current * 100 / maximum))

    printf '<span color="#00F0FF">%s%% </span> ' "$percent"
done

echo