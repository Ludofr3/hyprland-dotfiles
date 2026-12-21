-- style.lua
hl.config({
    general = {
        gaps_in = 3,
        gaps_out = 0,
        border_size = 2,
        col = {
            active_border = { colors = { "rgba(3783ADff)", "rgba(932F86ff)" }, angle = 0 },
            inactive_border = "rgba(595959aa)",
        },
        resize_on_border = false,
        allow_tearing = false,
        layout = "dwindle",
    },
    decoration = {
        active_opacity = 1.0,
        inactive_opacity = 1.0,
        rounding = 10,
        shadow = {
            enabled = false,
            range = 32,
            render_power = 4,
--            ignore_window = true,
            color = "rgba(00000030)",
        },
        blur = {
            enabled = true,
            size = 20,
            passes = 2,
            new_optimizations = true,
            xray = true,
            noise = 0.1,
            contrast = 1.0,
            brightness = 1.0,
            vibrancy = 0.0,
        },
    },
--    dwindle = { pseudotile = true, preserve_split = true },
})

-- était : bezier = myBezier, 0.05, 0.9, 0.1, 1.05
hl.curve("myBezier", { type = "bezier", points = { { 0.05, 0.9 }, { 0.1, 1.05 } } })

hl.animation({ leaf = "windows",          enabled = true, speed = 7, bezier = "myBezier" })
hl.animation({ leaf = "windowsOut",       enabled = true, speed = 7, bezier = "default", style = "popin 80%" })
hl.animation({ leaf = "fade",             enabled = true, speed = 7, bezier = "default" })
hl.animation({ leaf = "workspaces",       enabled = true, speed = 6, bezier = "default" })
-- était dans scratchpads.conf : animation = specialWorkspace, 1, 3, default, slidefadevert -100%
hl.animation({ leaf = "specialWorkspace", enabled = true, speed = 3, bezier = "default", style = "slidefadevert -100%" })
