#!/usr/bin/env bash

set -euo pipefail

xdg_config_home=${XDG_CONFIG_HOME:-"$HOME/.config"}
xdg_state_home=${XDG_STATE_HOME:-"$HOME/.local/state"}
waybar_styles="$xdg_config_home/waybar/styles"
waybar_style="$xdg_state_home/waybar/style.css"
script_dir=$(cd -- "$(dirname -- "${BASH_SOURCE[0]}")" && pwd)
rofi_config="$xdg_config_home/rofi/config-waybar-style.rasi"

if [[ ! -d "$waybar_styles" ]]; then
    echo "Error: Waybar styles directory not found: $waybar_styles" >&2
    exit 1
fi
if [[ ! -f "$rofi_config" ]]; then
    echo "Error: Rofi style configuration not found: $rofi_config" >&2
    exit 1
fi

current_name=""
if [[ -L "$waybar_style" ]]; then
    current_name=$(basename "$(readlink "$waybar_style")")
fi

mapfile -t options < <(find "$waybar_styles" -mindepth 1 -maxdepth 1 -type f -name '*.css' -printf '%f\n' | sort)
if [[ ${#options[@]} -eq 0 ]]; then
    echo "Error: no Waybar styles found in $waybar_styles" >&2
    exit 1
fi

marker='👉'
default_row=0
for i in "${!options[@]}"; do
    if [[ "${options[i]}" == "$current_name" ]]; then
        options[i]="$marker ${options[i]}"
        default_row=$i
        break
    fi
done

choice=$(printf '%s\n' "${options[@]}" | rofi -i -dmenu -config "$rofi_config" -selected-row "$default_row")
[[ -z "$choice" ]] && exit 0
choice=${choice#"$marker "}

selected="$waybar_styles/$choice"
if [[ ! -f "$selected" ]]; then
    echo "Error: Waybar style does not exist: $choice" >&2
    exit 1
fi

mkdir -p "$(dirname "$waybar_style")"
ln -sfn "$selected" "$waybar_style"
"$script_dir/Refresh.sh"
