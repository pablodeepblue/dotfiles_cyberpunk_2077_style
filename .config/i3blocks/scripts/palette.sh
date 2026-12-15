#!/usr/bin/env bash

# Load the i3/sway palette without duplicating its color values in scripts.
palette_file="${XDG_CONFIG_HOME:-$HOME/.config}/misc/pallet.conf"

if [[ -r "$palette_file" ]]; then
    while read -r name color; do
        case "$name" in
            UI_COLOR)   UI_COLOR=$color ;;
            ACTIVE_UI)  ACTIVE_UI=$color ;;
            ALERT_UI)   ALERT_UI=$color ;;
            NEUTRAL_UI) NEUTRAL_UI=$color ;;
            BACKGROUND)    BACKGROUND=$color ;;
            UI_BACKGROUND) UI_BACKGROUND=$color ;;
        esac
    done < <(sed -nE 's/^set \$([A-Z_]+) (#[[:xdigit:]]{6})$/\1 \2/p' "$palette_file")
fi

# Keep the blocks usable if the palette file is temporarily unavailable.
: "${UI_COLOR:=#E8232E}"
: "${ACTIVE_UI:=#00F0FF}"
: "${ALERT_UI:=#FCEE0A}"
: "${NEUTRAL_UI:=#C8CCCF}"
: "${BACKGROUND:=#0A0A14}"
: "${UI_BACKGROUND:=#2d1010}"
