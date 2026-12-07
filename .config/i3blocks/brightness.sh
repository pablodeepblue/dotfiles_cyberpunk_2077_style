#!/bin/bash

for device in /sys/class/backlight/*; do
    [ -e "$device/brightness" ] || continue

    name=$(basename "$device")
    current=$(cat "$device/brightness")
    maximum=$(cat "$device/max_brightness")

    percent=$((current * 100 / maximum))

    case $name in
        intel*)  label="Intel" ;;
        nvidia*) label="NVIDIA" ;;
        *)       label=$name ;;
    esac

    printf '<span color="#00F0FF">%s%% (%s) </span>' "$percent" "$label" 
done
echo
echo