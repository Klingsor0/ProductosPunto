#!/bin/sh
set -eu

if ! command -v Hyprland >/dev/null 2>&1; then
    printf '%s\n' 'Install Hyprland 0.55 or newer before launching this session.' >&2
    exit 1
fi
if [ -n "${DISPLAY:-}${WAYLAND_DISPLAY:-}" ]; then
    printf '%s\n' 'Launch this profile from a text TTY outside your graphical session.' >&2
    exit 1
fi
HYPR_DOTFILES_CONFIG=$(CDPATH='' cd -- "$(dirname -- "$0")/.config" && pwd)
export HYPR_DOTFILES_CONFIG
exec Hyprland --config "$HYPR_DOTFILES_CONFIG/hypr/hyprland.lua"
