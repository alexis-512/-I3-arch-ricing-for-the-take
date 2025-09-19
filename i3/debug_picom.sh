#!/bin/bash

# Debug script for picom configuration on EndeavourOS with i3
# Make sure this script is executable: chmod +x debug_picom.sh

echo "=== Picom Debug Script for EndeavourOS/i3 ==="
echo

# Check if picom is installed
if command -v picom &> /dev/null; then
    echo "✓ Picom is installed: $(which picom)"
    picom --version
else
    echo "✗ Picom is not installed"
    echo "Install with: sudo pacman -S picom"
    exit 1
fi

echo
echo "=== Configuration Files ==="

# Check for picom config in common locations
CONFIG_LOCATIONS=(
    "$HOME/.config/picom/picom.conf"
    "$HOME/.config/picom.conf"
    "$HOME/.picom.conf"
    "/etc/xdg/picom.conf"
)

echo "Checking configuration file locations:"
for config in "${CONFIG_LOCATIONS[@]}"; do
    if [[ -f "$config" ]]; then
        echo "✓ Found config: $config"
        echo "  Last modified: $(stat -c %y "$config")"
    else
        echo "✗ Not found: $config"
    fi
done

echo
echo "=== Process Information ==="

# Check if picom is running
if pgrep -x picom > /dev/null; then
    echo "✓ Picom is running"
    echo "Process details:"
    ps aux | grep picom | grep -v grep
else
    echo "✗ Picom is not running"
fi

echo
echo "=== i3 Configuration ==="

# Check i3 config for picom
I3_CONFIG="$HOME/.config/i3/config"
if [[ -f "$I3_CONFIG" ]]; then
    echo "✓ i3 config found: $I3_CONFIG"
    echo "Picom-related lines in i3 config:"
    grep -n -i "picom\|compton" "$I3_CONFIG" || echo "  No picom entries found"
else
    echo "✗ i3 config not found at $I3_CONFIG"
fi

echo
echo "=== Display Information ==="
echo "Current display: $DISPLAY"
echo "Window manager: $XDG_CURRENT_DESKTOP"
xrandr --query | grep " connected" | head -5

echo
echo "=== Log Files ==="

# Check common log locations
LOG_LOCATIONS=(
    "$HOME/.local/share/picom.log"
    "$HOME/.cache/picom.log"
    "/tmp/picom.log"
)

echo "Checking log file locations:"
for log in "${LOG_LOCATIONS[@]}"; do
    if [[ -f "$log" ]]; then
        echo "✓ Found log: $log"
        echo "  Size: $(stat -c %s "$log") bytes"
        echo "  Last 5 lines:"
        tail -5 "$log" | sed 's/^/    /'
    else
        echo "✗ Not found: $log"
    fi
done

echo
echo "=== Testing Picom ==="
echo "Testing picom with basic config..."

# Test picom
if picom --config /dev/null --backend glx --vsync --fading --fade-delta=5 --no-dock-shadow --no-dnd-shadow --shadow-radius=12 --shadow-offset-x=-15 --shadow-offset-y=-15 --shadow-opacity=0.3 --inactive-opacity=0.9 --active-opacity=1.0 --frame-opacity=0.9 --inactive-opacity-override --daemon --write-pid-file 2>&1 | head -10; then
    echo "✓ Picom test configuration seems to work"
    # Kill the test instance
    pkill -f "picom.*--config /dev/null" 2>/dev/null
else
    echo "✗ Picom test failed"
fi

echo
echo "=== Recommendations ==="
echo "1. Make sure picom is started in your i3 config:"
echo "   exec --no-startup-id picom -b"
echo
echo "2. Create a basic picom config at ~/.config/picom/picom.conf"
echo
echo "3. Restart i3 with: i3-msg restart"
echo
echo "4. Or start picom manually: picom -b"
echo
echo "=== Debug Complete ==="