local user_config = os.getenv("XDG_CONFIG_HOME") or os.getenv("HOME") .. "/.config"
local config = os.getenv("HYPR_DOTFILES_CONFIG") or user_config
local function quote(path)
    return "'" .. path:gsub("'", "'\\''") .. "'"
end

-- nwg-displays saves monitor rules here; retain automatic placement until its first save.
local monitor_rules = user_config .. "/hypr/monitors.lua"
local monitor_file = io.open(monitor_rules, "r")
if monitor_file then
    monitor_file:close()
    dofile(monitor_rules)
else
    hl.monitor({ output = "", mode = "preferred", position = "auto", scale = 1 })
end

hl.config({
    general = { layout = "dwindle", gaps_in = 8, gaps_out = 16, border_size = 0 },
    dwindle = { default_split_ratio = 1.236, preserve_split = true },
    decoration = {
        rounding = 0,
        shadow = { enabled = false },
        blur = {
            enabled = true,
            size = 11,
            passes = 3,
            noise = 0.018,
            vibrancy = 0.18,
            new_optimizations = true,
        },
    },
    input = {
        kb_layout = "us,es",
        kb_variant = "intl,",
        follow_mouse = 1,
        touchpad = { tap_to_click = true },
    },
    misc = { disable_hyprland_logo = true, force_default_wallpaper = 0 },
})

-- Map the Wacom One pen only to its own screen (hyprland.conf is ignored when this Lua config is used).
hl.device({ name = "wacom-one-pen-display-13-pen", output = "HDMI-A-2" })

hl.animation({ leaf = "workspaces", enabled = true, speed = 2, bezier = "default", style = "slidefade 15%" })

hl.on("hyprland.start", function()
    hl.exec_cmd(quote(config .. "/hypr/restart-waybar.sh"))
    hl.exec_cmd("dunst")
    hl.exec_cmd(quote(config .. "/hypr/session-services.sh"))
    hl.exec_cmd("blueman-applet")
    hl.exec_cmd(quote(config .. "/hypr/wallpaper.sh"))
end)

local dsp = hl.dsp
local function app(keys, command, options)
    hl.bind(keys, dsp.exec_cmd(command), options)
end

-- Keep the user's settings and load the glass palette last.
local kitty_dir = os.getenv("KITTY_CONFIG_DIRECTORY") or user_config .. "/kitty"
local kitty_config = kitty_dir .. "/kitty.conf"
local kitty_file = io.open(kitty_config, "r")
if kitty_file then
    kitty_file:close()
else
    kitty_config = config .. "/kitty/kitty.conf"
end
local kitty = "kitty --config " .. quote(kitty_config) ..
    " --config " .. quote(config .. "/kitty/hyprland-glass.conf")
app("SUPER + Return", kitty)
hl.bind("SUPER + BackSpace", dsp.window.close())
hl.bind("SUPER + SHIFT + BackSpace", dsp.window.kill())
hl.bind("SUPER + Tab", dsp.window.cycle_next())
hl.bind("SUPER + SHIFT + Tab", dsp.window.cycle_next({ next = false }))
hl.bind("SUPER + U", dsp.window.fullscreen({ mode = "fullscreen" }))
hl.bind("SUPER + ALT + O", dsp.window.float({ action = "toggle" }))
hl.bind("SUPER + ALT + R", dsp.layout("togglesplit"))
hl.bind("SUPER + ALT + I", dsp.window.move({ workspace = "special:hidden", follow = false }))
hl.bind("SUPER + SHIFT + ALT + I", dsp.workspace.toggle_special("hidden"))
hl.bind("ALT + SHIFT + Q", dsp.exit())
-- Reload Hyprland and restart Waybar (like bspc wm -r restarting polybar).
local restart_waybar = quote(config .. "/hypr/restart-waybar.sh")
app("ALT + SHIFT + R", "hyprctl reload; " .. restart_waybar)
app("ALT + SHIFT + Escape", restart_waybar)

for key, direction in pairs({ H = "l", J = "d", K = "u", L = "r" }) do
    hl.bind("SUPER + " .. key, dsp.focus({ direction = direction }))
    hl.bind("SUPER + SHIFT + " .. key, dsp.window.swap({ direction = direction }))
end
for workspace = 1, 11 do
    -- Hyprland IDs start at 1, while the desktop labels start at 0.
    local key = workspace == 11 and "X" or tostring(workspace - 1)
    local monitor = workspace <= 6 and "eDP-1" or "HDMI-A-2"
    hl.workspace_rule({
        workspace = tostring(workspace),
        monitor = monitor,
        persistent = true,
        default = workspace == 1 or workspace == 7,
    })
    hl.bind("CTRL + SUPER + " .. key, dsp.focus({ workspace = workspace }))
    hl.bind("CTRL + SUPER + SHIFT + " .. key, dsp.window.move({ workspace = workspace, follow = false }))
end
hl.bind("CTRL + SUPER + H", dsp.focus({ workspace = "m-1" }))
hl.bind("CTRL + SUPER + L", dsp.focus({ workspace = "m+1" }))
hl.bind("CTRL + SUPER + SHIFT + H", dsp.window.move({ workspace = "m-1", follow = false }))
hl.bind("CTRL + SUPER + SHIFT + L", dsp.window.move({ workspace = "m+1", follow = false }))
hl.bind("CTRL + SUPER + mouse_up", dsp.focus({ workspace = "m-1" }))
hl.bind("CTRL + SUPER + mouse_down", dsp.focus({ workspace = "m+1" }))
hl.bind("SUPER + mouse:272", dsp.window.drag(), { mouse = true })
hl.bind("SUPER + mouse:273", dsp.window.resize(), { mouse = true })

app("F5", "hyprctl switchxkblayout all next")
local screenshot = quote(config .. "/hypr/screenshot.sh")
app("CTRL + SUPER + S", screenshot)
app("SUPER + P", screenshot)
app("SUPER + F1", "rofi -show window")
app("SUPER + F2", "rofi -show run")
app("SUPER + F3", "rofi -show ssh")
app("SUPER + F6", "rofi -show drun")
app("SUPER + F7", "rofi -show power-menu -modi power-menu:rofi-power-menu")
app("SUPER + D", "MOZ_ENABLE_WAYLAND=1 firefox")
app("SUPER + R", kitty .. " ranger")
app("SUPER + V", kitty .. " nvim")
app("SUPER + E", "inkscape")
app("SUPER + SHIFT + E", "thunar")
app("SUPER + G", "google-chrome")
app("SUPER + C", "calibre")
app("SUPER + T", kitty .. " --class dotfiles-float vit")
app("SUPER + S", kitty .. " --class dotfiles-float less " .. quote(config .. "/hypr/hyprland.lua"))
app("SUPER + W", "if command -v wljs-notebook >/dev/null 2>&1; then exec wljs-notebook; fi; exec wljs-frontend")
app("SUPER + SHIFT + W", "snap run whatsie || notify-send Whatsie 'Could not start the Whatsie snap.'")
app("SUPER + B", "if command -v bricscadv26 >/dev/null 2>&1; then exec bricscadv26; fi; exec bricscadv23")
app("SUPER + Q", "if command -v speedcrunch >/dev/null 2>&1; then exec speedcrunch; fi; exec gnome-calculator")
app("SUPER + N", "snap run rnote")
app("SUPER + F", "flatpak run io.gitlab.news_flash.NewsFlash")
app("SUPER + M", "spotify")
app("SUPER + Z", "zotero")
app("SUPER + O", "obsidian")

app("XF86AudioRaiseVolume", "pactl set-sink-volume @DEFAULT_SINK@ +5%", { repeating = true })
app("XF86AudioLowerVolume", "pactl set-sink-volume @DEFAULT_SINK@ -5%", { repeating = true })
app("XF86AudioMute", "pactl set-sink-mute @DEFAULT_SINK@ toggle")
app("XF86AudioPlay", "playerctl play-pause")
app("XF86AudioNext", "playerctl next")
app("XF86AudioPrev", "playerctl previous")
app("XF86MonBrightnessUp", "brightnessctl set +5%", { repeating = true })
app("XF86MonBrightnessDown", "brightnessctl set 5%-", { repeating = true })

hl.window_rule({
    name = "floating-utilities",
    match = { class = "^(dotfiles-float|mpv|Shutter|PomoDoneApp|Xcinit[.]tcl|org[.]gnome[.]Nautilus|[Bb]lueman-manager|[Pp]avucontrol)$" },
    float = true,
})

hl.window_rule({
    name = "disable-window-blur-by-default",
    match = { class = ".*" },
    no_blur = true,
})
hl.window_rule({
    name = "kitty-frosted-glass",
    match = { class = "^(kitty|dotfiles-float)$" },
    no_blur = false,
    border_size = 1,
    border_color = { colors = { "rgba(b6d8ff80)", "rgba(83a0bc30)" }, angle = 135 },
})
hl.layer_rule({
    name = "waybar-glass",
    match = { namespace = "^waybar$" },
    blur = true,
    ignore_alpha = 0.15,
})

-- Match the audio overlay to Waybar's translucent glass.
hl.layer_rule({
    name = "quickshell-audio-glass",
    match = { namespace = "^quickshell-(audio|utils)$" },
    blur = true,
    ignore_alpha = 0.15,
})
