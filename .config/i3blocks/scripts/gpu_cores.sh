#!/usr/bin/env bash
# NVIDIA GPU usage for i3blocks, Cyberpunk palette.

source "$(dirname "${BASH_SOURCE[0]}")/palette.sh"

BARS=(▁ ▂ ▃ ▄ ▅ ▆ ▇ █)

pct=$(nvidia-smi --query-gpu=utilization.gpu --format=csv,noheader,nounits 2>/dev/null)
[[ $pct =~ ^[0-9]+$ ]] || { echo "<span color='$UI_COLOR'>N/A</span>"; exit 0; }

if   (( pct >= 80 )); then c=$UI_COLOR
elif (( pct >= 50 )); then c=$ALERT_UI
else c=$ACTIVE_UI; fi

idx=$(( pct * 8 / 100 )); (( idx > 7 )) && idx=7

printf '<span color="%s">%3d%% %s</span>\n' "$c" "$pct" "${BARS[idx]}"
