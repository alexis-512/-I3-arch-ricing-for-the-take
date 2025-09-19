#!/bin/bash

# Kill existing eww processes
pkill eww

# Launch the cyberpunk widget
eww --config ~/.config/eww/cyberpunk_widget daemon &
sleep 1
eww --config ~/.config/eww/cyberpunk_widget open cyberpunk_widget
