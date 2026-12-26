#!/usr/bin/env bash

# Wallpaper paths for each workspace
declare -A wallpapers=(
    [1]="$HOME/Wallpapers/flying_city.jpg"
    [2]="$HOME/Wallpapers/girl_city.jpg"
    [3]="$HOME/Wallpapers/girl_with_rabbits.jpg"
    # Add more as needed...
)

# Get current workspace - with error handling
workspace_json=$(hyprctl activeworkspace -j) || {
    echo "Error: unable to get the active workspace from hyprctl." >&2
    exit 1
}
current_workspace=$(jq -er '.id | select(type == "number")' <<< "$workspace_json") || {
    echo "Error: invalid active workspace response from hyprctl." >&2
    exit 1
}

# Set wallpaper for current workspace
if [[ -v "wallpapers[$current_workspace]" ]]; then
    wallpaper=${wallpapers[$current_workspace]}
    if [[ ! -f "$wallpaper" ]]; then
        echo "Error: wallpaper file not found: $wallpaper" >&2
        exit 1
    fi
    if ! command -v awww >/dev/null 2>&1; then
        echo "Error: awww is not installed or not available in PATH." >&2
        exit 1
    fi
    awww img "$wallpaper" --transition-type wipe --transition-duration 0.3
fi
