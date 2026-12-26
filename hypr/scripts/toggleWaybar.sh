#!/usr/bin/env bash

set -euo pipefail

if pgrep -x waybar >/dev/null; then
    pkill -x waybar
else
    script_dir=$(cd -- "$(dirname -- "${BASH_SOURCE[0]}")" && pwd)
    "$script_dir/waybar-session.sh" >/dev/null 2>&1 &
fi
