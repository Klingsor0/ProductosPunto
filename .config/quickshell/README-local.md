CPU, memory, storage, media and network widgets adapted from https://github.com/SirAllap/quickshell-popups (MIT), commit 52fea438a72a10f993a8c55e8b6f8fbb6db803a3.

The theme reads Pywal colors. Unavailable machine-specific fan and cache actions are hidden; CPU opens GNOME System Monitor. The media popup requires Debian package qml6-module-qtquick-effects; until installed, the bar opens pavucontrol instead. The existing NetworkManager applet remains available for VPN and other full network controls. The optional network popup uses NetworkManager for Wi-Fi and BlueZ for Bluetooth; it is not a complete replacement.

The media widget uses a top-right layer-shell overlay below Waybar, with its background and Hyprland blur matched to the bar. Its position is fixed to the screen edge, not attached to the precise Waybar button.
