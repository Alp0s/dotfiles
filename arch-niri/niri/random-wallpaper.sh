#!/usr/bin/env bash
dir="$HOME/Изображения/wallpapers"
wall=($dir/*)
n=${#wall[@]}
pick="${wall[RANDOM % n]}"
killall swaybg 2>/dev/null
swaybg -i "$pick" -m fill &
sleep 1
echo "$pick" > "$dir/.current"
ln -sf "$pick" "$HOME/.config/swaylock/wallpaper.jpg"
