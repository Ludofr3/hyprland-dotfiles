#!/usr/bin/env bash

set -euo pipefail

xdg_config_home=${XDG_CONFIG_HOME:-"$HOME/.config"}
xdg_state_home=${XDG_STATE_HOME:-"$HOME/.local/state"}
waybar_layouts="$xdg_config_home/waybar/layouts"
waybar_config="$xdg_state_home/waybar/config"
script_dir=$(cd -- "$(dirname -- "${BASH_SOURCE[0]}")" && pwd)
rofi_config="$xdg_config_home/rofi/config-waybar-layout.rasi"

if [[ ! -d "$waybar_layouts" ]]; then
    echo "Error: Waybar layouts directory not found: $waybar_layouts" >&2
    exit 1
fi
if [[ ! -f "$rofi_config" ]]; then
    echo "Error: Rofi layout configuration not found: $rofi_config" >&2
    exit 1
fi

current_name=""
if [[ -L "$waybar_config" ]]; then
    current_name=$(basename "$(readlink "$waybar_config")")
fi

mapfile -t options < <(find "$waybar_layouts" -mindepth 1 -maxdepth 1 -type f \( -name '*.jsonc' -o -name '*.json' \) -printf '%f\n' | sort)
if [[ ${#options[@]} -eq 0 ]]; then
    echo "Error: no Waybar layouts found in $waybar_layouts" >&2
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

selected="$waybar_layouts/$choice"
if [[ ! -f "$selected" ]]; then
    echo "Error: Waybar layout does not exist: $choice" >&2
    exit 1
fi

mkdir -p "$(dirname "$waybar_config")"
ln -sfn "$selected" "$waybar_config"
"$script_dir/Refresh.sh"
