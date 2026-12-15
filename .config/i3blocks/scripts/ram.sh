#!/usr/bin/env bash

source "$(dirname "${BASH_SOURCE[0]}")/palette.sh"
free -h | awk -v color="$ACTIVE_UI" '/^Mem/ {printf "<span color=\"%s\">%s/%s</span>\n", color, $3, $2}'
