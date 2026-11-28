#!/bin/sh
set -eu

choice=$(printf '%s\n' 'Extend desktop' 'Mirror laptop screen' 'Laptop screen only' |
    rofi -dmenu -i -no-custom -p Displays) || exit 0

# The laptop panel must stay available when mirroring or disabling HDMI.
monitors=$(hyprctl -j monitors all)
if ! printf '%s\n' "$monitors" | jq -e 'any(.[]; .name == "eDP-1" and .disabled != true)' >/dev/null; then
    notify-send "Displays" "The laptop panel is unavailable."
    exit 1
fi
if ! printf '%s\n' "$monitors" | jq -e 'any(.[]; .name == "HDMI-A-2")' >/dev/null; then
    notify-send "Displays" "No HDMI display is connected."
    exit 0
fi

case "$choice" in
    'Extend desktop')
        rule='hl.monitor({output="HDMI-A-2",mode="preferred",position="auto-right",scale=1})'
        ;;
    'Mirror laptop screen')
        rule='hl.monitor({output="HDMI-A-2",mode="preferred",position="auto-right",scale=1,mirror="eDP-1"})'
        ;;
    'Laptop screen only')
        rule='hl.monitor({output="HDMI-A-2",disabled=true})'
        ;;
    *) exit 0 ;;
esac
result=$(hyprctl eval "$rule")
case "$result" in
    *error*) notify-send "Displays" "$result"; exit 1 ;;
esac
