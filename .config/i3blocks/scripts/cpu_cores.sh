#!/usr/bin/env bash
# Per-core CPU usage for i3blocks, Cyberpunk palette.
# MODE=bars (default) -> ▂▅█▁...   MODE=numbers -> 12 45 3 ...
SAMPLE=${SAMPLE:-0.5}
MODE=${MODE:-bars}

source "$(dirname "${BASH_SOURCE[0]}")/palette.sh"

BARS=(▁ ▂ ▃ ▄ ▅ ▆ ▇ █)

snap() {
  # name, total jiffies (user..steal), idle (idle+iowait)
  awk '/^cpu/ { t=0; for (i=2;i<=9;i++) t+=$i; print $1, t, $5+$6 }' /proc/stat
}

declare -A T1 I1
names=()
while read -r n t i; do T1[$n]=$t; I1[$n]=$i; names+=("$n"); done < <(snap)
sleep "$SAMPLE"

color() {  # $1 = percent
  if   (( $1 >= 80 )); then echo "$UI_COLOR"
  elif (( $1 >= 50 )); then echo "$ALERT_UI"
  else echo "$ACTIVE_UI"; fi
}

total=""; cores=""
while read -r n t i; do
  dt=$(( t - T1[$n] )); di=$(( i - I1[$n] ))
  (( dt > 0 )) && pct=$(( (dt - di) * 100 / dt )) || pct=0
  c=$(color "$pct")
  if [[ $n == cpu ]]; then
    total="<span color=\"$c\">$(printf '%3d%%' "$pct")</span>"
  elif [[ $MODE == numbers ]]; then
    cores+="<span color=\"$c\">$(printf '%2d' "$pct")</span> "
  else
    idx=$(( pct * 8 / 100 )); (( idx > 7 )) && idx=7
    cores+="<span color=\"$c\">${BARS[idx]}</span>"
  fi
done < <(snap)

echo "$total<span color=\"$NEUTRAL_UI\"></span> ${cores% }"
