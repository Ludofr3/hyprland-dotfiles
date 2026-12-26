-- keybinds.lua
local mainMod = "SUPER"

-- Lancer des applis
hl.bind(mainMod .. " + Q", hl.dsp.exec_cmd("kitty"))
hl.bind(mainMod .. " + V", hl.dsp.exec_cmd("code"))
hl.bind(mainMod .. " + W", hl.dsp.exec_cmd("brave"))
hl.bind(mainMod .. " + E", hl.dsp.exec_cmd("nautilus --new-window"))
hl.bind(mainMod .. " + R", hl.dsp.exec_cmd("wofi --show drun"))

-- Fenêtres
hl.bind(mainMod .. " + SHIFT + Q",         hl.dsp.window.close())                        -- était killactive
hl.bind(mainMod .. " + SHIFT + F", hl.dsp.window.fullscreen({ mode = "fullscreen" }))
hl.bind(mainMod .. " + F",         hl.dsp.window.fullscreen({ mode = "maximized" })) -- était fullscreen, 1
hl.bind(mainMod .. " + CTRL + F",  hl.dsp.window.float({ action = "toggle" }))   -- était togglefloating
hl.bind(mainMod .. " + P",         hl.dsp.window.pseudo())
hl.bind(mainMod .. " + G",         hl.dsp.group.toggle())                        -- était togglegroup
hl.bind(mainMod .. " + M",         hl.dsp.exit())

-- Focus et déplacement
for _, d in ipairs({ "left", "right", "up", "down" }) do
    hl.bind(mainMod .. " + " .. d,        hl.dsp.focus({ direction = d }))
    hl.bind(mainMod .. " + CTRL + " .. d, hl.dsp.window.move({ direction = d }))
end

-- Workspaces F1..F11
for i = 1, 11 do
    hl.bind(mainMod .. " + F" .. i,         hl.dsp.focus({ workspace = i }))
    hl.bind(mainMod .. " + SHIFT + F" .. i, hl.dsp.window.move({ workspace = i }))
end

-- Scroll workspaces
hl.bind(mainMod .. " + mouse_down", hl.dsp.focus({ workspace = "e+1" }))
hl.bind(mainMod .. " + mouse_up",   hl.dsp.focus({ workspace = "e-1" }))

-- Souris : déplacer / redimensionner
hl.bind(mainMod .. " + mouse:272", hl.dsp.window.drag(),   { mouse = true })
hl.bind(mainMod .. " + mouse:273", hl.dsp.window.resize(), { mouse = true })

-- Luminosité
hl.bind("XF86MonBrightnessUp",   hl.dsp.exec_cmd("brightnessctl set 4%+"))
hl.bind("XF86MonBrightnessDown", hl.dsp.exec_cmd("brightnessctl set 4%-"))

-- Volume
hl.bind("XF86AudioRaiseVolume", hl.dsp.exec_cmd("wpctl set-volume -l 1.0 @DEFAULT_SINK@ 5%+"))
hl.bind("XF86AudioLowerVolume", hl.dsp.exec_cmd("wpctl set-volume -l 1.0 @DEFAULT_SINK@ 5%-"))
hl.bind("XF86AudioMute",        hl.dsp.exec_cmd("wpctl set-mute @DEFAULT_SINK@ toggle"))

-- Screenshot
hl.bind(mainMod .. " + SHIFT + S", hl.dsp.exec_cmd('grim -g "$(slurp -d)" - | wl-copy'))

-- Lock screen + suspend
local lock = "hyprlock & (sleep 2; systemctl suspend)"
hl.bind(mainMod .. " + L", hl.dsp.exec_cmd(lock))

-- HyprPanel
hl.bind(mainMod .. " + SHIFT + B", hl.dsp.exec_cmd("hyprpanel toggleWindow bar-0"))

-- Toggle waybar
hl.bind(mainMod .. " + A", hl.dsp.exec_cmd("~/.config/hypr/scripts/toggleWaybar.sh"))

-- Reload Hyprland configuration
hl.bind(mainMod .. " + SHIFT + R", hl.dsp.exec_cmd("hyprctl reload"))

-- Alt-tab (hyprswitch, à réinstaller : voir section 3)
hl.bind("ALT + TAB", hl.dsp.exec_cmd("hyprswitch simple --sort-recent"))
