# Hyprland profile

This branch carries the bspwm workflow over to Wayland. Dwindle gives you binary-tree tiling, 16 px outer gaps and borderless windows. Waybar follows the Polybar layout with workspaces and window titles on the left and Spotify, volume, backlight, system stats and the clock on the right. Use **Files** to mount and eject removable drives in Thunar. Click **Vol** to toggle mute, right-click for the audio popup, or middle-click for full audio settings. Click **Displays** to open nwg-displays; right-click for the extend, mirror and laptop-only menu. A screen-sharing indicator appears while an app shares a screen through the Hyprland portal.

## Try the branch

Use Hyprland 0.55 or newer. The clickable workspace buttons also work with Trixie’s Waybar 0.12 and use Python 3 to follow Hyprland’s workspace events. The original machine runs Debian 12 Bookworm, whose configured repositories have no Hyprland candidate. Debian 13 Trixie lists Hyprland in backports. See [Debian packages](https://packages.debian.org/search?keywords=hyprland&searchon=sourcenames).

The session uses Kitty, Wayland-capable Rofi, Dunst, swaybg, and Waybar. Install Grim, Slurp, wl-clipboard, xdg-user-dirs and libnotify tools for screenshots. Media and applet shortcuts use playerctl, pactl, pavucontrol, brightnessctl, nm-applet and blueman-applet. Install Thunar and GVfs with UDisks support for removable drives, and configure your distribution’s Hyprland portal and PipeWire for screen sharing. The power menu uses [rofi-power-menu](https://github.com/jluttine/rofi-power-menu) from your PATH.

From a text TTY, launch the profile directly from this worktree.

```sh
./launch-hyprland.sh
```

The launcher points Hyprland and Waybar at this checkout. Applications such as Kitty, Neovim and Rofi read their usual user configs, which also lets them pick up any local edits. The wallpaper loads the image path saved by Pywal, with a dark solid fallback. Outputs use their preferred modes at scale 1 and automatic placement. Use `hyprctl monitors all` to identify connectors if you want fixed positions.

## Kitty and Waybar glass

Hyprland blurs Kitty and Waybar using its Kawase compositor effect. Kitty uses a 78% opaque dark tint, a light foreground, and a pastel ANSI palette. The Kitty shortcuts load [the glass palette](.config/kitty/hyprland-glass.conf) after your regular settings. ANSI black remains dark for applications that use it as a background. Applications such as Neovim can supply their own colors. New Kitty windows let Dwindle decide their size so a remembered maximized state cannot cover the other tiles.

Waybar sits flush against the top and sides of each screen with a neutral translucent tint. The active workspace is marked in bold. The backdrop blur is configured in [hyprland.lua](.config/hypr/hyprland.lua), and the bar tint is in [style.css](.config/waybar/style.css). Open a fresh Kitty window after changing its palette. Restart Waybar or the session after changing its styling.

## Shortcuts

Waybar shows 0–V on the laptop panel (`eDP-1`) and VI–X on the external display (`HDMI-A-2`), including empty workspaces.

| Shortcut | Action |
| --- | --- |
| Super + Return / R / V | Kitty / Ranger / Neovim |
| Super + H/J/K/L | Move focus |
| Super + Shift + H/J/K/L | Swap windows |
| Ctrl + Super + 0–9 or X | Switch workspace, in 0, I, … X order |
| Ctrl + Super + Shift + 0–9 or X | Send a window to that workspace |
| Super + Alt + I / Super + Alt + Shift + I | Stash a window / toggle the stash |
| F5 | Switch US International and Spanish layouts |
| Super + F1 / F2 / F3 / F6 | Rofi windows / run / SSH / apps |
| Super + F7 | Power menu |
| Ctrl + Super + S or Super + P | Select a screenshot region, save it in Pictures/Screenshots and copy it |
| Super + D | Open a Firefox window |
| Super + W / Super + Shift + W | WLJS Notebook / Whatsie |
| Super + B / Q | BricsCAD / calculator |
| Alt + Shift + R / Q | Reload / exit Hyprland |

If Firefox is open in another graphical session, quit it there before opening it in Hyprland so Firefox can use your existing profile.

The Displays menu uses Hyprland's monitor controls for temporary layout changes and requires jq. The sxhkd helper menus and app-specific window-follow scripts have no direct port here. The config uses native output placement and a special workspace for hiding windows.

## GitHub references

- [kokopi-dev/dotfiles](https://github.com/kokopi-dev/dotfiles/tree/master/hyprland) pairs Hyprland with Waybar, Rofi and Thunar after a move from bspwm. This is the closest match to the original workflow.
- [b2-3c/dotfiles](https://github.com/b2-3c/dotfiles) pairs Kitty with Rofi and Waybar in a full Catppuccin desktop. This profile uses that app combination with colors from the existing Polybar setup.
- [Cartoone9/dotfiles](https://github.com/Cartoone9/dotfiles) provides a fuller Wayland workflow with Grim, Slurp, wl-clipboard, playerctl and brightnessctl. This profile uses those tools for capture and laptop controls.
- [Hyprland’s Lua example](https://github.com/hyprwm/Hyprland/blob/v0.55.2/example/hyprland.lua) provides the configuration API.

## Display and popup utilities

The locally installed nwg-displays 0.4.4 uses `python3-gi`, `python3-i3ipc`, and `gir1.2-gtklayershell-0.1`. It saves monitor rules to `~/.config/hypr/monitors.lua`, which the Hyprland configuration loads when present. Workspaces retain their existing assignments. The Quickshell popup adaptations and their source are described in `.config/quickshell/README-local.md`. Quickshell and `qml6-module-qtquick-effects` are required. NetworkManager’s tray applet remains available for VPNs.
