#!/usr/bin/env bash

set -euo pipefail

if pgrep -x waybar >/dev/null; then
    pkill -TERM -x waybar

    for _ in {1..20}; do
        pgrep -x waybar >/dev/null || exit 0
        sleep 0.1
    done

    echo "Error: Waybar did not stop after SIGTERM." >&2
    exit 1
else
    script_dir=$(cd -- "$(dirname -- "${BASH_SOURCE[0]}")" && pwd)
    "$script_dir/waybar-session.sh" >/dev/null 2>&1 &
fi
