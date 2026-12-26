#!/usr/bin/env bash

set -euo pipefail

script_dir=${XDG_CONFIG_HOME:-"$HOME/.config"}/hypr/scripts

if pgrep -x waybar >/dev/null; then
    pkill -x waybar
fi

"$script_dir/waybar-session.sh" >/dev/null 2>&1 &