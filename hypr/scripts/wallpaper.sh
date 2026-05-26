#!/bin/bash

WALLDIR="$HOME/Pictures/Wallpapers"

wall=$(find "$WALLDIR" -type f | shuf -n 1)

# Wallpaper transition
swww img "$wall" \
    --transition-type grow \
    --transition-pos "$(hyprctl cursorpos)" \
    --transition-fps 60 \
    --transition-duration 1

# Generate pywal colors
wal -i "$wall"

# Update fuzzel transparency with pywal colors
~/.config/hypr/scripts/update-fuzzel.sh

# Reload Waybar
pkill waybar
waybar &

# Reload swaync
swaync-client -rs

# Reload Hyprland
hyprctl reload

