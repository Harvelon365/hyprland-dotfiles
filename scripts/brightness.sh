#!/usr/bin/env bash

hyprlight -n 5 "$1"

pct=$(brightnessctl info -m | cut -d, -f4)
notify-send -r 7777 -t 2000 "Brightness: $pct"