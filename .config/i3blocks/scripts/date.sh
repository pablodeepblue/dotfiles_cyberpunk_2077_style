#!/usr/bin/env bash

source "$(dirname "${BASH_SOURCE[0]}")/palette.sh"
date "+<span color=\"$ACTIVE_UI\">%a %d %b</span> <span color=\"$ACTIVE_UI\">%H:%M:%S</span>"
