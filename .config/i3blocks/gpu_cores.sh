#!/usr/bin/env bash
# Multi-GPU usage for i3blocks, Cyberpunk palette.
# Supports NVIDIA (nvidia-smi), AMD (sysfs), Intel (intel_gpu_top + jq).
# MODE=numbers (default) -> 34% 87%    MODE=bars -> ▃█
# TEMP=1 -> append temperature (NVIDIA/AMD)
MODE=${MODE:-numbers}
TEMP=${TEMP:-0}

CYAN="#00F0FF"; GOLD="#FCEE0A"; RED="#E8232E"; GREY="#C8CCCF"
BARS=(▁ ▂ ▃ ▄ ▅ ▆ ▇ █)

color() {
  if   (( $1 >= 80 )); then echo "$RED"
  elif (( $1 >= 50 )); then echo "$GOLD"
  else echo "$CYAN"; fi
}

# Each entry: "percent temp"  (temp may be empty)
gpus=()

# NVIDIA: one line per GPU
if command -v nvidia-smi >/dev/null 2>&1; then
  while IFS=', ' read -r u t; do
    [[ $u =~ ^[0-9]+$ ]] && gpus+=("$u $t")
  done < <(nvidia-smi --query-gpu=utilization.gpu,temperature.gpu \
             --format=csv,noheader,nounits 2>/dev/null)
fi

# AMD (amdgpu): no radeontop needed
for d in /sys/class/drm/card[0-9]/device; do
  f="$d/gpu_busy_percent"
  [[ -r $f ]] || continue
  u=$(<"$f")
  t=$(cat "$d"/hwmon/hwmon*/temp1_input 2>/dev/null | head -1)
  gpus+=("$u ${t:+$(( t / 1000 ))}")
done

# Intel: needs jq and CAP_PERFMON (or root) for intel_gpu_top
if command -v intel_gpu_top >/dev/null 2>&1 && command -v jq >/dev/null 2>&1; then
  u=$(intel_gpu_top -J -s 500 -n 2 2>/dev/null |
      jq -r '[.. | objects | select(has("engines"))] | last
             | .engines["Render/3D"].busy // empty' 2>/dev/null)
  [[ -n $u ]] && gpus+=("$(printf '%.0f' "$u") ")
fi

if (( ${#gpus[@]} == 0 )); then
  echo "<span color=\"$GREY\">N/A</span>"
  exit 0
fi

out=()
for g in "${gpus[@]}"; do
  read -r pct temp <<< "$g"
  (( pct > 100 )) && pct=100
  c=$(color "$pct")
  if [[ $MODE == bars ]]; then
    idx=$(( pct * 8 / 100 )); (( idx > 7 )) && idx=7
    s="<span color=\"$c\">${BARS[idx]}</span>"
  else
    s="<span color=\"$c\">$(printf '%3d%%' "$pct")</span>"
  fi
  [[ $TEMP == 1 && -n $temp ]] && s+="<span color=\"$GREY\"> ${temp}°</span>"
  out+=("$s")
done

if [[ $MODE == bars ]]; then
  printf '%s\n' "$(IFS=; echo "${out[*]}")"
else
  sep=" <span color=\"$GREY\">│</span> "
  res=""; for s in "${out[@]}"; do res+="${res:+$sep}$s"; done
  echo "$res"
fi