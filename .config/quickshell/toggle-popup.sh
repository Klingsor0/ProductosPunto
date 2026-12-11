#!/bin/sh
set -eu
case "${1:-}" in cpu|memory|storage|media|network) popup=$1 ;; *) exit 2 ;; esac
if [ "$popup" = media ] && ! dpkg-query -W -f='${db:Status-Status}' qml6-module-qtquick-effects 2>/dev/null | grep -qx installed; then
    exec pavucontrol
fi
path="${XDG_CONFIG_HOME:-$HOME/.config}/quickshell/$popup"
if quickshell kill --path "$path" >/dev/null 2>&1; then
    exit 0
fi
exec quickshell --no-duplicate --path "$path"
