hl.monitor({ output = "DP-1", mode = "1920x1080@320", position = "1080x0", scale = 1 })
hl.monitor({ output = "HDMI-A-1", mode = "1920x1080@75", position = "0x0", scale = 1, transform = 1 })
hl.monitor({ output = "eDP-1", mode = "preferred", position = "auto", scale = 1.2 })
hl.monitor({ output = "", mode = "preferred", position = "auto", scale = 1 })

hl.env("ELECTRON_OZONE_PLATFORM_HINT", "auto")
hl.env("XCURSOR_THEME", "Adwaita")
hl.env("XCURSOR_SIZE", "24")

local ok, colors = pcall(dofile, os.getenv("HOME") .. "/.config/hypr/colors.lua")
if not ok then
    colors = { active_border = "rgb(c0c0c0)", inactive_border = "rgba(40404099)" }
end

local mod = "SUPER"
local terminal = "alacritty"
local fileManager = "alacritty -e ranger"
local menu = "rofi -show drun"

hl.on("hyprland.start", function()
    hl.exec_cmd("dbus-update-activation-environment --systemd WAYLAND_DISPLAY XDG_CURRENT_DESKTOP")
    hl.exec_cmd("awww-daemon")
    hl.exec_cmd("swaync")
    hl.exec_cmd("wallpaper; waybar")
    hl.exec_cmd("wl-paste --watch cliphist store")
end)

hl.config({
    input = {
        kb_layout = "us",
        repeat_delay = 300,
        repeat_rate = 60,
        follow_mouse = 1,
        touchpad = {
            natural_scroll = true,
            disable_while_typing = true,
        },
    },

    cursor = {
        no_hardware_cursors = true,
        default_monitor = "DP-1",
    },

    general = {
        gaps_in = 6,
        gaps_out = 8,
        border_size = 2,
        col = {
            active_border = colors.active_border,
            inactive_border = colors.inactive_border,
        },
        layout = "dwindle",
        allow_tearing = false,
    },

    decoration = {
        rounding = 14,
        rounding_power = 2,
        active_opacity = 1.0,
        inactive_opacity = 0.95,
        blur = {
            enabled = true,
            size = 6,
            passes = 2,
            xray = false,
        },
        shadow = {
            enabled = true,
            range = 20,
            render_power = 3,
            color = 0xa6000000,
        },
    },

    animations = {
        enabled = true,
    },

    dwindle = {
        preserve_split = true,
    },

    misc = {
        vrr = 2,
        force_default_wallpaper = 0,
        disable_hyprland_logo = true,
        disable_splash_rendering = true,
    },
})

hl.curve("snap", { type = "bezier", points = { { 0.05, 0.9 }, { 0.1, 1.0 } } })
hl.curve("out", { type = "bezier", points = { { 0.2, 0.0 }, { 0.2, 1.0 } } })
hl.curve("easy", { type = "spring", mass = 1, stiffness = 238.1191, damping = 24.21279333 })

hl.animation({ leaf = "global", enabled = true, speed = 4, bezier = "snap" })
hl.animation({ leaf = "windows", enabled = true, speed = 3, spring = "easy" })
hl.animation({ leaf = "windowsIn", enabled = true, speed = 3, spring = "easy", style = "popin 80%" })
hl.animation({ leaf = "windowsOut", enabled = true, speed = 2, bezier = "out", style = "popin 85%" })
hl.animation({ leaf = "fade", enabled = true, speed = 3, bezier = "snap" })
hl.animation({ leaf = "fadeIn", enabled = true, speed = 3, bezier = "snap" })
hl.animation({ leaf = "fadeOut", enabled = true, speed = 2, bezier = "out" })
hl.animation({ leaf = "layers", enabled = true, speed = 3, bezier = "snap" })
hl.animation({ leaf = "layersIn", enabled = true, speed = 3, bezier = "snap", style = "fade" })
hl.animation({ leaf = "layersOut", enabled = true, speed = 2, bezier = "out", style = "fade" })
hl.animation({ leaf = "border", enabled = true, speed = 4, bezier = "snap" })
hl.animation({ leaf = "workspaces", enabled = true, speed = 3, bezier = "snap", style = "slide" })

hl.layer_rule({
    name = "waybar-glass",
    match = { namespace = "^waybar$" },
    blur = true,
    ignore_alpha = 0.3,
    animation = "slide top",
})

hl.layer_rule({
    name = "rofi-glass",
    match = { namespace = "^rofi$" },
    blur = true,
    ignore_alpha = 0.3,
    animation = "popin 90%",
})

hl.layer_rule({
    name = "swaync-glass",
    match = { namespace = "^swaync-(control-center|notification-window)$" },
    blur = true,
    ignore_alpha = 0.3,
})

hl.layer_rule({
    name = "swaync-panel-slide",
    match = { namespace = "^swaync-control-center$" },
    animation = "slide right",
})

hl.bind(mod .. " + Return", hl.dsp.exec_cmd(terminal))
hl.bind(mod .. " + space", hl.dsp.exec_cmd(menu))
hl.bind("ALT + SHIFT + E", hl.dsp.exec_cmd(fileManager))
hl.bind(mod .. " + Q", hl.dsp.window.close())
hl.bind(mod .. " + F", hl.dsp.window.fullscreen())
hl.bind(mod .. " + SHIFT + space", hl.dsp.window.float({ action = "toggle" }))
hl.bind(mod .. " + N", hl.dsp.layout("togglesplit"))
hl.bind("CTRL + S", hl.dsp.window.pin())
hl.bind(mod .. " + SHIFT + E", hl.dsp.exec_cmd([[test "$(printf 'No\nYes' | rofi -dmenu -i -p 'Exit Hyprland?')" = Yes && hyprctl dispatch 'hl.dsp.exit()']]))

hl.bind(mod .. " + P", hl.dsp.exec_cmd("screenshot region"))
hl.bind(mod .. " + SHIFT + P", hl.dsp.exec_cmd("screenshot window"))
hl.bind(mod .. " + CTRL + P", hl.dsp.exec_cmd("screenshot monitor"))
hl.bind("Print", hl.dsp.exec_cmd("screenshot all"))
hl.bind(mod .. " + ALT + P", hl.dsp.exec_cmd("screenshot region --edit"))
hl.bind(mod .. " + CTRL + C", hl.dsp.exec_cmd("hyprpicker -a"))
hl.bind(mod .. " + V", hl.dsp.exec_cmd("cliphist list | rofi -dmenu -display-columns 2 | cliphist decode | wl-copy"))
hl.bind("CTRL + SHIFT + L", hl.dsp.exec_cmd("pidof hyprlock || hyprlock"))

for key, dir in pairs({ H = "left", J = "down", K = "up", L = "right" }) do
    hl.bind(mod .. " + " .. key, hl.dsp.focus({ direction = dir }))
    hl.bind(mod .. " + SHIFT + " .. key, hl.dsp.window.move({ direction = dir }))
end

hl.bind(mod .. " + CTRL + H", hl.dsp.window.resize({ x = -40, y = 0, relative = true }), { repeating = true })
hl.bind(mod .. " + CTRL + J", hl.dsp.window.resize({ x = 0, y = 40, relative = true }), { repeating = true })
hl.bind(mod .. " + CTRL + K", hl.dsp.window.resize({ x = 0, y = -40, relative = true }), { repeating = true })
hl.bind(mod .. " + CTRL + L", hl.dsp.window.resize({ x = 40, y = 0, relative = true }), { repeating = true })

for i = 1, 10 do
    local key = i % 10
    hl.bind(mod .. " + " .. key, hl.dsp.focus({ workspace = i }))
    hl.bind(mod .. " + SHIFT + " .. key, hl.dsp.window.move({ workspace = i }))
end

hl.bind(mod .. " + mouse:272", hl.dsp.window.drag(), { mouse = true })
hl.bind(mod .. " + mouse:273", hl.dsp.window.resize(), { mouse = true })

hl.bind("CTRL + I", hl.dsp.exec_cmd("pamixer -i 10"), { repeating = true })
hl.bind("CTRL + O", hl.dsp.exec_cmd("pamixer -d 10"), { repeating = true })
hl.bind("CTRL + M", hl.dsp.exec_cmd("pamixer -t"))
hl.bind("XF86AudioRaiseVolume", hl.dsp.exec_cmd("pamixer -i 10"), { locked = true, repeating = true })
hl.bind("XF86AudioLowerVolume", hl.dsp.exec_cmd("pamixer -d 10"), { locked = true, repeating = true })
hl.bind("XF86AudioMute", hl.dsp.exec_cmd("pamixer -t"), { locked = true })
hl.bind("XF86AudioPlay", hl.dsp.exec_cmd("playerctl play-pause"), { locked = true })
hl.bind("XF86AudioNext", hl.dsp.exec_cmd("playerctl next"), { locked = true })
hl.bind("XF86AudioPrev", hl.dsp.exec_cmd("playerctl previous"), { locked = true })
hl.bind("XF86MonBrightnessUp", hl.dsp.exec_cmd("brightnessctl set 10%+"), { locked = true, repeating = true })
hl.bind("XF86MonBrightnessDown", hl.dsp.exec_cmd("brightnessctl set 10%-"), { locked = true, repeating = true })
