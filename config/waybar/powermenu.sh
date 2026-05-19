#!/usr/bin/env bash

chosen=$(printf "Shutdown\nReboot\nLogout" | wofi --dmenu --prompt "Power Menu")

case $chosen in
    Shutdown) systemctl poweroff ;;
    Reboot) systemctl reboot ;;
    Logout) hyprctl dispatch exit ;;
esac
