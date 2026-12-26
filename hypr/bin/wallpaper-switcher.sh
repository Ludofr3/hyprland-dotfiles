#!/usr/bin/env bash

set -euo pipefail

declare -A wallpapers=(
    [1]="${HOME}/Wallpapers/flying_city.jpg"
    [2]="${HOME}/Wallpapers/girl_city.jpg"
    [3]="${HOME}/Wallpapers/girl_with_rabbits.jpg"
)

if [[ $# -gt 1 ]]; then
    echo "Usage: $0 [workspace-id]" >&2
    exit 2
fi

if [[ $# -eq 1 ]]; then
    current_workspace=$1
else
    workspace_json=$(hyprctl activeworkspace -j) || {
        echo "Error: unable to get the active workspace from hyprctl." >&2
        exit 1
    }
    current_workspace=$(jq -er '.id | select(type == "number")' <<< "$workspace_json") || {
        echo "Error: invalid active workspace response from hyprctl." >&2
        exit 1
    }
fi

if [[ ! "$current_workspace" =~ ^[1-9][0-9]*$ ]]; then
    echo "Error: invalid workspace ID: $current_workspace" >&2
    exit 1
fi

if [[ ! -v "wallpapers[$current_workspace]" ]]; then
    echo "No wallpaper configured for workspace $current_workspace." >&2
    exit 0
fi

wallpaper=${wallpapers[$current_workspace]}
if [[ ! -f "$wallpaper" ]]; then
    echo "Error: wallpaper file not found: $wallpaper" >&2
    exit 1
fi
if ! command -v awww >/dev/null 2>&1; then
    echo "Error: awww is not installed or not available in PATH." >&2
    exit 1
fi

runtime_dir=${XDG_RUNTIME_DIR:-/run/user/$(id -u)}
mkdir -p "$runtime_dir"
exec 9>"$runtime_dir/wallpaper-switcher.lock"
if ! flock -n 9; then
    exit 0
fi

awww img "$wallpaper" --transition-type wipe --transition-duration 0.3
