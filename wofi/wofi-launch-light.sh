#!/usr/bin/env bash

CONFIG="$HOME/.config/wofi/config/config"
STYLE="$HOME/.config/wofi/src/latte/style.css"

if [[ ! $(pidof wofi) ]]; then
    uwsm-app -- wofi --show drun --conf "${CONFIG}" --style "${STYLE}"
else
    pkill wofi
fi