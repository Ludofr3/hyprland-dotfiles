#!/usr/bin/env bash

set -euo pipefail

xdg_config_home=${XDG_CONFIG_HOME:-"$HOME/.config"}
xdg_state_home=${XDG_STATE_HOME:-"$HOME/.local/state"}
waybar_static="$xdg_config_home/waybar"
waybar_state="$xdg_state_home/waybar"

mkdir -p "$waybar_state"

initialize_link() {
    local active=$1
    local default_target=$2

    if [[ -L "$active" ]]; then
        [[ -e "$active" ]] && return 0
        rm -f "$active"
    elif [[ -e "$active" ]]; then
        echo "Error: active Waybar selection is not a symlink: $active" >&2
        return 1
    fi

    if [[ ! -f "$default_target" ]]; then
        echo "Error: default Waybar resource not found: $default_target" >&2
        return 1
    fi
    ln -s "$default_target" "$active"
}

initialize_link "$waybar_state/config" "$waybar_static/layouts/default.jsonc" || exit 1
initialize_link "$waybar_state/style.css" "$waybar_static/styles/default.css" || exit 1

if [[ ! -e "$waybar_state/config" || ! -e "$waybar_state/style.css" ]]; then
    echo "Error: active Waybar configuration or style is missing." >&2
    exit 1
fi

exec waybar --config "$waybar_state/config" --style "$waybar_state/style.css"
