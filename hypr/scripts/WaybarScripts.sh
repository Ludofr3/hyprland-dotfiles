#!/usr/bin/env bash

set -euo pipefail

terminal=${WAYBAR_TERMINAL:-kitty}

case ${1:-} in
    --btop)
        exec "$terminal" --title btop sh -c 'exec btop'
        ;;
    --nvtop)
        exec "$terminal" --title nvtop sh -c 'exec nvtop'
        ;;
    --nmtui)
        exec "$terminal" sh -c 'exec nmtui'
        ;;
    --term)
        exec "$terminal"
        ;;
    --files)
        exec nautilus --new-window
        ;;
    *)
        echo "Usage: $0 [--btop | --nvtop | --nmtui | --term | --files]" >&2
        exit 2
        ;;
esac