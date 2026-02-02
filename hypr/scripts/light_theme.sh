#!/bin/bash

CONFIG_DIR="$HOME/.config"
KVANTUM_THEME="KvArc"

#GTK
gsettings set org.gnome.desktop.interface gtk-theme 'adw-gtk3'
gsettings set org.gnome.desktop.interface color-scheme 'prefer-light'
#Icons
gsettings set org.gnome.desktop.interface icon-theme 'Colloid-Light'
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
sed -i '/^\[Appearance\]/,/^\[/{s/^icon_theme=.*/icon_theme=Colloid-Light/}' ~/.config/qt5ct/qt5ct.conf
#Qt6ct
sed -i '/^\[Appearance\]/,/^\[/{s/^icon_theme=.*/icon_theme=Colloid-Light/}' ~/.config/qt6ct/qt6ct.conf

#Swaync
ln -sf "$CONFIG_DIR/swaync/sway-light.css" "$CONFIG_DIR/swaync/style.css"
swaync-client -rs
#Wofi
ln -sf "$CONFIG_DIR/wofi/wofi-launch-light.sh" "$CONFIG_DIR/wofi/wofi-launch.sh"
#Btop
ln -sf "$CONFIG_DIR/btop/themes/btop-light.theme" "$CONFIG_DIR/btop/themes/current.theme"
#Waybar
ln -sf "$CONFIG_DIR/waybar/waybar-light.css" "$CONFIG_DIR/waybar/style.css"
pkill waybar && uwsm-app -- waybar &
#Wallpaper
hyprctl hyprpaper preload "$HOME/Pictures/Wallpapers/wallpaper-light.jpg"
hyprctl hyprpaper wallpaper DP-3, "$HOME/Pictures/Wallpapers/wallpaper-light.jpg"
ln -sf "$CONFIG_DIR/hypr/hyprpaper-light.conf" "$CONFIG_DIR/hypr/hyprpaper.conf"
#Hyprlock
ln -sf "$CONFIG_DIR/hypr/hyprlock-light.conf" "$CONFIG_DIR/hypr/hyprlock.conf"

notify-send -h int:transient:1 "Light theme applied."