-- hyprland.lua — config principale (Hyprland 0.57)

-- ######### VARIABLES #########
local terminal    = "kitty"
local editor      = "code"
local web         = "firefox"
local fileManager = "nautilus --new-window"
local menu        = "wofi --show drun"

-- ######### MONITORS #########
hl.monitor({ output = "",     mode = "preferred", position = "0x0",     scale = 1 })
hl.monitor({ output = "DP-1", mode = "preferred", position = "0x-1080", scale = 1 })
-- Anciens profils nwg-displays (réactiver si besoin) :
-- hl.monitor({ output = "eDP-1",    mode = "1920x1200@60.03", position = "0x0",   scale = 1.0 })
-- hl.monitor({ output = "HDMI-A-1", mode = "1920x1080@60.0",  position = "0x379", scale = 0.9 })

-- ######### ENVIRONMENT #########
-- Environment variables for XCursor fallback
hl.env("XCURSOR_THEME", "Bibata-Modern-Ice")
hl.env("XCURSOR_SIZE", "24")

-- Hyprcursor theme (if using .hlc format)
hl.env("HYPRCURSOR_THEME", "Bibata-Modern-Ice")
hl.env("HYPRCURSOR_SIZE", "24")

-- ######### AUTOSTART #########
hl.on("hyprland.start", function()
    hl.exec_cmd("hyprctl setcursor Bibata-Modern-Ice 24")
    hl.exec_cmd("dbus-update-activation-environment --systemd WAYLAND_DISPLAY XDG_CURRENT_DESKTOP XDG_SESSION_TYPE HYPRLAND_INSTANCE_SIGNATURE")
    hl.exec_cmd('systemctl --user start awww.service')
    hl.exec_cmd('for i in $(seq 1 30); do awww query >/dev/null 2>&1 && break; sleep 0.1; done; awww query >/dev/null 2>&1 || { echo "Error: awww.service did not become available" >&2; notify-send "Wallpaper" "AWWW daemon is unavailable" 2>/dev/null || true; exit 1; }')
    hl.exec_cmd("~/.config/hypr/bin/wallpaper-switcher.sh")
    hl.exec_cmd("~/.config/hypr/scripts/waybar-session.sh")
    hl.exec_cmd("nm-applet --indicator")
    hl.exec_cmd("blueman-applet")
end)

-- Apply wallpapers through the native Lua event API. The event supplies the
-- workspace object; regular workspace IDs are available as .id.
hl.on("workspace.active", function(workspace)
    if workspace and workspace.id then
        hl.exec_cmd("~/.config/hypr/bin/wallpaper-switcher.sh " .. tostring(workspace.id))
    end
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
