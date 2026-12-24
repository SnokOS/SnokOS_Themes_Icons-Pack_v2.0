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
PS3='Select an option: '
options=("Install Package" "Update System" "Quit")

select opt in "${options[@]}"
do
    case $opt in
        "Install Package")
            echo "Installing package..."
            # Add install command here
            ;;
        "Update System")
            echo "Updating system..."
            # Add update command here
            ;;
        "Quit")
            break
            ;;
        *) echo "Invalid option $REPLY";;
    esac
done
