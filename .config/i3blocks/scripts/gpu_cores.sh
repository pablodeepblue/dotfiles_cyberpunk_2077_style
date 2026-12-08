#!/usr/bin/env bash
# NVIDIA GPU usage for i3blocks, Cyberpunk palette.

CYAN="#00F0FF"; GOLD="#fcee0a"; RED="#E8232E"; GREY="#C8CCCF"
BARS=(▁ ▂ ▃ ▄ ▅ ▆ ▇ █)

pct=$(nvidia-smi --query-gpu=utilization.gpu --format=csv,noheader,nounits 2>/dev/null)
[[ $pct =~ ^[0-9]+$ ]] || { echo "<span color='$RED'>N/A</span>"; exit 0; }

if   (( pct >= 80 )); then c=$RED
elif (( pct >= 50 )); then c=$GOLD
else c=$CYAN; fi

idx=$(( pct * 8 / 100 )); (( idx > 7 )) && idx=7

printf '<span color="%s">%3d%% %s</span>\n' "$c" "$pct" "${BARS[idx]}"