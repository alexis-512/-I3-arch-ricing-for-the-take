#!/bin/bash

# Get screen resolution
screen_res=$(xrandr | grep '*' | awk '{print $1}')
screen_width=$(echo "$screen_res" | cut -d'x' -f1)
screen_height=$(echo "$screen_res" | cut -d'x' -f2)

# Calculate sidebar position
sidebar_width=80
sidebar_x=$((screen_width - sidebar_width))

# Create the sidebar with proper desktop widget behavior
yad --title="CyberSidebar" \
    --no-buttons \
    --undecorated \
    --skip-taskbar \
    --skip-pager \
    --sticky \
    --on-top=false \
    --window-type=desktop \
    --geometry=${sidebar_width}x${screen_height}+${sidebar_x}+0 \
    --borders=0 \
    --fixed \
    --form \
    --field="󰐥 Shutdown:BTN" 'systemctl poweroff' \
    --field="󰜉 Reboot:BTN" 'systemctl reboot' \
    --field="󰌾 Lock:BTN" 'i3lock' \
    --field="󰕾 Volume:SLIDER" '50!0..100!1' \
    --field="󰃠 Brightness:SLIDER" '50!0..100!1' \
    --field=" Play/Pause:BTN" 'playerctl play-pause' \
    --field=" Mixer:BTN" 'pavucontrol' \
    --field="󰖩 Network:BTN" 'nm-connection-editor' \
    --field="󰱼 Apps:BTN" 'rofi -show drun' \
    --button="Close!gtk-close":1 | while IFS="|" read -r _ _ _ volume brightness _; do
        # Update volume and brightness when sliders change
        pactl set-sink-volume @DEFAULT_SINK@ "$volume%"
        brightnessctl set "$brightness%"
    done