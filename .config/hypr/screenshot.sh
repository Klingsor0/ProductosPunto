#!/bin/sh
set -eu
region=$(slurp) || exit 0
directory="$(xdg-user-dir PICTURES)/Screenshots"
mkdir -p "$directory"
file=$(mktemp --suffix=.png "$directory/$(date +%Y-%m-%d_%H-%M-%S)-XXXXXX")
if ! grim -g "$region" "$file"; then
    rm -f -- "$file"
    exit 1
fi
wl-copy --type image/png < "$file"
notify-send "Screenshot saved" "$file"
