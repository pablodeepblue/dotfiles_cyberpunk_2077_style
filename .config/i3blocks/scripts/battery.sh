#!/usr/bin/env bash

source "$(dirname "${BASH_SOURCE[0]}")/palette.sh"

if [ "$(cat /sys/class/power_supply/AC/online 2>/dev/null)" = "1" ]; then
    p=" (CHG)"
else
    p=""
fi

cat /sys/class/power_supply/BAT0/capacity 2>/dev/null | awk -v p="$p" -v active_ui="$ACTIVE_UI" -v alert_ui="$ALERT_UI" '{
    c = ($1 < 10) ? alert_ui : active_ui
    printf "<span color=\"%s\">%s%%%s</span>\n", c, $1, p
}'
