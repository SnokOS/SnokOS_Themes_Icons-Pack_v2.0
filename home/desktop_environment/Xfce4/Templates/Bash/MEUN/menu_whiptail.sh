#!/bin/bash
# A simple menu-driven script
####[ COLOR ]###################################
# \033]01;31\] # pink
# \033]00m\]   # white
# \033]01;36\] # bold green
# \033]02;36\] # green
# \033]01;34\] # blue
# \033]01;33\] # bold yellow
# \033[0;31m     # rad
################################################
OPTION=$(whiptail --title "Menu Example" --menu "Choose an option" 15 60 4 \
"1" "Install" \
"2" "Update" \
"3" "Exit" 3>&1 1>&2 2>&3)

case $OPTION in
    1) echo "Installing..." ;;
    2) echo "Updating..." ;;
    3) exit 0 ;;
esac
