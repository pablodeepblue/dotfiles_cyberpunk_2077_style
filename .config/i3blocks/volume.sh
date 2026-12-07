#!/usr/bin/env bash
# Volume block for i3blocks (PipeWire/WirePlumber), Cyberpunk palette.
# Click: left = mute, right = pavucontrol, scroll = volume up/down.
SINK=@DEFAULT_AUDIO_SINK@
CYAN="#00F0FF"; RED="#ff4d4d"; GREY="#6b7280"; GOLD="#d9a62b"

case "$BLOCK_BUTTON" in
  1) wpctl set-mute "$SINK" toggle ;;
  3) setsid pavucontrol >/dev/null 2>&1 & ;;
  4) wpctl set-volume -l 1.0 "$SINK" 5%+ ;;
  5) wpctl set-volume "$SINK" 5%- ;;
esac

if ! out=$(wpctl get-volume "$SINK" 2>/dev/null); then
  echo "<span color=\"$RED\">N/A</span>"
  exit 0
fi

vol=$(awk '{printf "%.0f", $2*100}' <<< "$out")

if [[ $out == *MUTED* ]]; then
  echo "<span color=\"$GOLD\">MUTE (${vol}%)</span>"
else
  echo "<span color=\"$CYAN\">${vol}%</span>"
fi