# install with pacman :
brightnessctl
nmtui
pipewire
wireplumber
swaylock // recheck
swayidle // recheck
grim
slurp
waybar
blueman
pavucontrol
tlp # power savings


# install with yay
awww-git # wallpaper daemon and workspace wallpaper switching
swaylock-effects-git
webcord // this discord distribution works better with hyprland (notably screen sharing)
hyprswitch // alt tabs
xdg-desktop-portal-hyprland-git
eww // need validation
ags-hyprpanel-git
matugen-bin
tlpui

# others 
spotify-launcher
https://community.spotify.com/t5/Desktop-Linux/Guide-Play-Spotify-links-in-running-client/td-p/4647308
### vpn
wireguard-tools
wireguird

# login theme
https://github.com/stepanzubkov/where-is-my-sddm-theme/tree/main?tab=readme-ov-file

# NVIDIA EGPU
https://wiki.archlinux.org/title/External_GPU
install `bolt` (pacman)
check that the command `nm-applet --indicator` is working

# on first use :
### think to enable your network manager :
`sudo systemctl start NetworkManager`
`sudo systemctl enable NetworkManager`
### then use nmtui to connect to your network

