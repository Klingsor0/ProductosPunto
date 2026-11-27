#!/bin/sh
set -eu

# Pywal writes the current wallpaper path as plain text.
wal_file=${XDG_CACHE_HOME:-"$HOME/.cache"}/wal/wal
wallpaper=
if [ -r "$wal_file" ]; then
    wallpaper=$(cat "$wal_file")
fi
if [ -n "$wallpaper" ] && [ -f "$wallpaper" ]; then
    exec swaybg -m fill -i "$wallpaper"
fi
exec swaybg -c '#06080a'
