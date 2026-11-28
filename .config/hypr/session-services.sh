#!/bin/sh

# The user bus can outlive the X11 desktop that originally started it.
export XDG_SESSION_TYPE=wayland
if dbus-update-activation-environment --systemd \
    WAYLAND_DISPLAY DISPLAY XDG_CURRENT_DESKTOP XDG_SESSION_TYPE; then
    systemctl --user restart xdg-desktop-portal-hyprland.service xdg-desktop-portal.service
fi

# nm-applet is single-instance on the user bus. Replace a legacy X11 tray
# applet so the Wayland indicator can claim the name.
owner=$(busctl --user call org.freedesktop.DBus /org/freedesktop/DBus \
    org.freedesktop.DBus GetConnectionUnixProcessID s \
    org.freedesktop.network-manager-applet 2>/dev/null | awk '$1 == "u" {print $2}')
if [ -n "$owner" ] && [ "$(cat "/proc/$owner/comm" 2>/dev/null)" = nm-applet ] &&
    tr '\000' '\n' < "/proc/$owner/environ" | grep -qx 'XDG_SESSION_TYPE=x11'; then
    kill -TERM "$owner"
    for attempt in 1 2 3 4 5 6 7 8 9 10; do
        kill -0 "$owner" 2>/dev/null || break
        sleep .1
    done
fi
exec env GDK_BACKEND=wayland nm-applet --indicator
