#!/usr/bin/env bash
# /* ---- 💫 https://github.com/JaKooLit 💫 ---- */  #
# This file used on waybar modules sourcing defaults set in $HOME/.config/hypr/UserConfigs/01-UserDefaults.conf

# Define the path to the config file
config_file=$HOME/.config/hypr/UserConfigs/01-UserDefaults.conf

# Check if the config file exists
if [[ ! -f "$config_file" ]]; then
    echo "Error: Configuration file not found!"
    exit 1
fi

term_command=()
files_command=()
while IFS= read -r line || [[ -n "$line" ]]; do
    [[ "$line" =~ ^[[:space:]]*\$?([[:alpha:]_][[:alnum:]_]*)[[:space:]]*=[[:space:]]*(.*)$ ]] || continue
    key=${BASH_REMATCH[1]}
    value=${BASH_REMATCH[2]}
    value=${value%%#*}
    value="${value#"${value%%[![:space:]]*}"}"
    value="${value%"${value##*[![:space:]]}"}"
    value=${value%\"}
    value=${value#\"}
    value=${value%\'}
    value=${value#\'}
    case "$key" in
        term) read -r -a term_command <<< "$value" ;;
        files) read -r -a files_command <<< "$value" ;;
    esac
done < "$config_file"

# Check if $term is set correctly
if [[ ${#term_command[@]} -eq 0 ]]; then
    echo "Error: \$term is not set in the configuration file!"
    exit 1
fi

# Execute accordingly based on the passed argument
if [[ "$1" == "--btop" ]]; then
    "${term_command[@]}" --title btop sh -c 'btop'
elif [[ "$1" == "--nvtop" ]]; then
    "${term_command[@]}" --title nvtop sh -c 'nvtop'
elif [[ "$1" == "--nmtui" ]]; then
    "${term_command[@]}" nmtui
elif [[ "$1" == "--term" ]]; then
    "${term_command[@]}" &
elif [[ "$1" == "--files" ]]; then
    if [[ ${#files_command[@]} -eq 0 ]]; then
        echo "Error: \$files is not set in the configuration file!" >&2
        exit 1
    fi
    "${files_command[@]}" &
else
    echo "Usage: $0 [--btop | --nvtop | --nmtui | --term | --files]"
    echo "--btop       : Open btop in a new term"
    echo "--nvtop      : Open nvtop in a new term"
    echo "--nmtui      : Open nmtui in a new term"
    echo "--term   : Launch a term window"
    echo "--files  : Launch a file manager"
fi