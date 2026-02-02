#!/bin/bash

CONFIG_DIR="$HOME/.config"
KVANTUM_THEME="KvArcDark"

#GTK
gsettings set org.gnome.desktop.interface gtk-theme 'adw-gtk3-dark' 
gsettings set org.gnome.desktop.interface color-scheme 'prefer-dark'
#Icons
gsettings set org.gnome.desktop.interface icon-theme 'Colloid-Dark'
#Kvantum
kvantummanager --set $KVANTUM_THEME
#Kdenlive
kwriteconfig5 --file kdenliverc --group UiSettings --key ColorScheme $KVANTUM_THEME
kwriteconfig5 --file kdenliverc --group UiSettings --key ColorSchemePath $KVANTUM_THEME.colors
#Krita
kwriteconfig5 --file kritarc --group theme --key Theme $KVANTUM_THEME
#Kate
kwriteconfig5 --file katerc --group UiSettings --key ColorScheme $KVANTUM_THEME
#KWrite
kwriteconfig5 --file kwriterc --group UiSettings --key ColorScheme $KVANTUM_THEME
#Dolphin
kwriteconfig5 --file dolphinrc --group UiSettings --key ColorScheme $KVANTUM_THEME
#Gwenview
kwriteconfig5 --file gwenviewrc --group UiSettings --key ColorScheme $KVANTUM_THEME
#Qt5ct
sed -i '/^\[Appearance\]/,/^\[/{s/^icon_theme=.*/icon_theme=Colloid-Dark/}' ~/.config/qt5ct/qt5ct.conf
#Qt6ct
sed -i '/^\[Appearance\]/,/^\[/{s/^icon_theme=.*/icon_theme=Colloid-Dark/}' ~/.config/qt6ct/qt6ct.conf

#Swaync
ln -sf "$CONFIG_DIR/swaync/sway-dark.css" "$CONFIG_DIR/swaync/style.css"
swaync-client -rs
#Wofi
ln -sf "$CONFIG_DIR/wofi/wofi-launch-dark.sh" "$CONFIG_DIR/wofi/wofi-launch.sh"
#Btop
ln -sf "$CONFIG_DIR/btop/themes/btop-dark.theme" "$CONFIG_DIR/btop/themes/current.theme"
#Waybar
ln -sf "$CONFIG_DIR/waybar/waybar-dark.css" "$CONFIG_DIR/waybar/style.css"
pkill waybar && uwsm-app -- waybar &
#Wallpaper
hyprctl hyprpaper preload "$HOME/Pictures/Wallpapers/wallpaper-dark.jpg"
hyprctl hyprpaper wallpaper DP-3, "$HOME/Pictures/Wallpapers/wallpaper-dark.jpg"
ln -sf "$CONFIG_DIR/hypr/hyprpaper-dark.conf" "$CONFIG_DIR/hypr/hyprpaper.conf"
#Hyprlock
ln -sf "$CONFIG_DIR/hypr/hyprlock-dark.conf" "$CONFIG_DIR/hypr/hyprlock.conf"

notify-send -h int:transient:1 "Dark theme applied."