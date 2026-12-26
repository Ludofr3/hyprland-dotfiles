work in progress.
Goal : a simple hyprland config with no overkill extras

You should install things in the `to_install` file.

## Waybar and Rofi deployment

The repository's `waybar/` directory is deployed immutably under
`$XDG_CONFIG_HOME/waybar` (normally `~/.config/waybar`). Active layout and CSS
selections are symlinks managed only under `$XDG_STATE_HOME/waybar` (normally
`~/.local/state/waybar`) by the launcher and selection scripts.

The Rofi theme files in `rofi/` must be deployed under
`$XDG_CONFIG_HOME/rofi/` so the layout and style selectors can find:

- `config-waybar-layout.rasi`
- `config-waybar-style.rasi`

## Hyprland reloads and NixOS updates

Use `Super+Shift+R` (or run `hyprctl reload`) to reload the running Hyprland
configuration. This does not activate a new NixOS system generation.

To apply a newly selected NixOS configuration without rebooting, run
`sudo nixos-rebuild switch` from the NixOS configuration checkout. If the
configuration is a flake, use
`sudo nixos-rebuild switch --flake /path/to/nixos-config#hostname` instead.
Changes to Hyprland's system package or other components that are already
running may require ending the current graphical session and logging in again;
`hyprctl reload` cannot replace the running compositor binary.

For update hyprland repository after change you should use an alias for simplify `alias hypr-update='function _hypr-update() { cd "/home/johnDoe/hyprland-dotfiles" && cp -r "/home/johnDoe/.config/hypr" . && git add . && git commit -m "${1}" && git push; }; _hypr-update`
This alias will be write in your `.bashrc` or `.zshrc` and update it with `source .bashrc` or `source .zshrc`.
After that you can just close your terminal and reopen it.
