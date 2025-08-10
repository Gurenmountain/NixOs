#!/usr/bin/env bash

# swww — обои
pgrep -x swww-daemon >/dev/null || swww-daemon &
sleep 0.5
swww img ~/Wallpapers/gruvbox-mountain-village.png &

# nm-applet — сеть
command -v nm-applet >/dev/null && nm-applet --indicator &
