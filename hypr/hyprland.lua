-- hyprland.lua — config principale (Hyprland 0.57)

-- ######### VARIABLES #########
local terminal    = "kitty"
local editor      = "code"
local web         = "firefox"
local fileManager = "dolphin"
local menu        = "wofi --show drun"

-- ######### MONITORS #########
hl.monitor({ output = "",     mode = "preferred", position = "0x0",     scale = 1 })
hl.monitor({ output = "DP-1", mode = "preferred", position = "0x-1080", scale = 1 })
-- Anciens profils nwg-displays (réactiver si besoin) :
-- hl.monitor({ output = "eDP-1",    mode = "1920x1200@60.03", position = "0x0",   scale = 1.0 })
-- hl.monitor({ output = "HDMI-A-1", mode = "1920x1080@60.0",  position = "0x379", scale = 0.9 })

-- ######### ENVIRONMENT #########
hl.env("XCURSOR_SIZE", "24")
hl.env("HYPRCURSOR_SIZE", "24")

-- ######### AUTOSTART #########
hl.on("hyprland.start", function()
    hl.exec_cmd("dbus-update-activation-environment --systemd WAYLAND_DISPLAY XDG_CURRENT_DESKTOP")
    hl.exec_cmd("waybar")
    hl.exec_cmd("awww-daemon & sleep 1; ~/.config/hypr/bin/wallpaper-switcher.sh")
    hl.exec_cmd('socat -u UNIX-CONNECT:/tmp/hypr/$HYPRLAND_INSTANCE_SIGNATURE/.socket2.sock - | while read -r line; do [[ "$line" == workspace* ]] && ~/.config/hypr/bin/wallpaper-switcher.sh; done &')
    hl.exec_cmd("nm-applet --indicator")
    hl.exec_cmd("blueman-applet")
end)

-- ######### RULES #########
hl.window_rule({
    name = "suppress-maximize",
    match = { class = ".*" },
    suppress_event = "maximize",
})

-- ######### MISC #########
hl.config({
    misc = {
        force_default_wallpaper = 0,
        disable_hyprland_logo = true,
        focus_on_activate = true,
        font_family = "Sans",
    },
    debug = { vfr = true }, -- était misc.vfr
})

-- ######### MODULES #########
require("input")
require("style")
require("keybinds")
require("scratchpads")
