#!/usr/bin/env bash
# Volume block for i3blocks (PulseAudio or PipeWire), Cyberpunk palette.
# Uses pactl (PulseAudio / pipewire-pulse), falls back to wpctl (WirePlumber).
# Click: left = mute, right = pavucontrol, scroll = volume up/down.
source "$(dirname "${BASH_SOURCE[0]}")/palette.sh"

STEP=5; MAX=100

if command -v pactl >/dev/null && pactl info >/dev/null 2>&1; then
  SINK=@DEFAULT_SINK@
  # Prints the first channel's volume in percent
  get_vol() {
    LC_ALL=C pactl get-sink-volume "$SINK" 2>/dev/null |
      awk 'match($0, /[0-9]+%/) {print substr($0, RSTART, RLENGTH-1); f=1; exit} END {exit !f}'
  }
  is_muted() { [[ $(LC_ALL=C pactl get-sink-mute "$SINK" 2>/dev/null) == *yes* ]]; }
  toggle_mute() { pactl set-sink-mute "$SINK" toggle; }
  vol_up() {
    local v
    v=$(get_vol) || return
    v=$((v + STEP))
    pactl set-sink-volume "$SINK" "$((v > MAX ? MAX : v))%"
  }
  vol_down() { pactl set-sink-volume "$SINK" "-${STEP}%"; }
else
  SINK=@DEFAULT_AUDIO_SINK@
  get_vol() {
    local out
    out=$(LC_ALL=C wpctl get-volume "$SINK" 2>/dev/null) || return 1
    LC_ALL=C awk '{printf "%.0f", $2*100}' <<< "$out"
  }
  is_muted() { [[ $(wpctl get-volume "$SINK" 2>/dev/null) == *MUTED* ]]; }
  toggle_mute() { wpctl set-mute "$SINK" toggle; }
  vol_up() { wpctl set-volume -l "$((MAX / 100)).0" "$SINK" "${STEP}%+"; }
  vol_down() { wpctl set-volume "$SINK" "${STEP}%-"; }
fi

case "$BLOCK_BUTTON" in
  1) toggle_mute ;;
  3) setsid pavucontrol >/dev/null 2>&1 & ;;
  4) vol_up ;;
  5) vol_down ;;
esac

if ! vol=$(get_vol); then
  echo "<span color=\"$UI_COLOR\">N/A</span>"
  exit 0
fi

if is_muted; then
  echo "<span color=\"$ALERT_UI\">MUTE (${vol}%)</span>"
else
  echo "<span color=\"$ACTIVE_UI\">${vol}%</span>"
fi
