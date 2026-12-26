-- scratchpads.lua
local mainMod  = "SUPER"
local terminal = "kitty"

-- Discord (WebCord)
hl.workspace_rule({ workspace = "special:discord", gaps_out = 50 })
hl.bind(mainMod .. " + D", hl.dsp.workspace.toggle_special("discord"))
hl.window_rule({ name = "discord-special", match = { class = "^(.*discord.*)$" }, workspace = "special:discord" })
hl.window_rule({ name = "webcord-special", match = { class = "^(.*WebCord.*)$" }, workspace = "special:discord" })

-- Spotify
hl.workspace_rule({ workspace = "special:spotify", gaps_out = 50 })
hl.bind(mainMod .. " + S", hl.dsp.workspace.toggle_special("spotify"))
hl.window_rule({ name = "spotify-special", match = { class = "^(.*Spotify.*)$" }, workspace = "special:spotify" })

-- Terminal flottant
hl.workspace_rule({ workspace = "special:scratchterm", gaps_out = 50 })
hl.bind(mainMod .. " + T", hl.dsp.workspace.toggle_special("scratchterm"))

local workspace_apps = {
    ["special:discord"] = "webcord",
    ["special:spotify"] = "spotify",
    ["special:scratchterm"] = terminal,
}

hl.on("workspace.created", function(workspace)
    local app = workspace_apps[workspace.name]
    if workspace.is_empty and app then
        hl.exec_cmd(app)
    end
end)

-- Fenêtres flottantes
hl.window_rule({ name = "float-blueman", match = { class = "blueman-manager" }, float = true })
hl.window_rule({ name = "float-nm",      match = { class = "nm-connection-editor" }, float = true })
hl.window_rule({ name = "float-pavu",    match = { class = "org.pulseaudio.pavucontrol" }, float = true })
