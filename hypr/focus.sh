#!/usr/bin/env bash

className=$1

if [[ -z "$className" ]]; then
    echo "Usage: $0 <window-class>" >&2
    exit 2
fi

clients=$(hyprctl -j clients) || {
    echo "Error: unable to get clients from hyprctl." >&2
    exit 1
}
running=$(jq -r --arg class "$className" \
    'first(.[] | select(.class == $class) | .workspace.id) // empty' <<< "$clients") || {
    echo "Error: invalid client data returned by hyprctl." >&2
    exit 1
}

if [[ -n "$running" ]]; then
    if [[ ! "$running" =~ ^-?[0-9]+$ ]]; then
        echo "Error: invalid workspace ID returned by hyprctl: $running" >&2
        exit 1
    fi
    hyprctl dispatch workspace "$running"
fi