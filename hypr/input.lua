-- input.lua
hl.config({
    input = {
        kb_layout = "fr",
        kb_options = "numpad:mac",
        follow_mouse = 1,
        sensitivity = 0.2,
        touchpad = { natural_scroll = true },
    },
})

-- était : gesture = 3, horizontal, workspace
hl.gesture({ fingers = 3, direction = "horizontal", action = "workspace" })

-- était : device { name = logitech-g502... }
hl.device({
    name = "logitech-g502-hero-gaming-mouse",
    sensitivity = 0.0,
    accel_profile = "flat",
})
