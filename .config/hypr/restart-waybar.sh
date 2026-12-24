#!/bin/sh
# Restart Waybar: stop any running bar (even a frozen one) and start a fresh one.
config=${HYPR_DOTFILES_CONFIG:-${XDG_CONFIG_HOME:-$HOME/.config}}

pkill -x waybar
for attempt in 1 2 3 4 5 6 7 8 9 10; do
    pgrep -x waybar >/dev/null || break
    sleep .1
done
pkill -KILL -x waybar 2>/dev/null

exec setsid -f waybar -c "$config/waybar/config.jsonc" -s "$config/waybar/style.css" \
    >/dev/null 2>&1
