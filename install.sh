#!/bin/bash

clear

banner() {
echo "━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━"
echo ""
echo " __  __    _    ___ _   _    __  __ _____ _   _ _   _ "
echo "|  \/  |  / \  |_ _| \ | |  |  \/  | ____| \ | | | | |"
echo "| |\/| | / _ \  | ||  \| |  | |\/| |  _| |  \| | | | |"
echo "| |  | |/ ___ \ | || |\  |  | |  | | |___| |\  | |_| |"
echo "|_|  |_/_/   \_\___|_| \_|  |_|  |_|_____|_| \_|\___/ "
echo ""
echo "━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━"
}

menu() {
echo "  1) Panel Installation"
echo "  2) Wings Installation"
echo "  3) Uninstall Tools"
echo "  4) Blueprint+Theme+Extensions"
echo "  5) Cloudflare Setup"
echo "  6) System Information"
echo "  7) Tailscale (install + up)"
echo "  8) Database Setup"
echo "  0) Exit"
echo "━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━"
}

panel_install() {
echo "Installing Pterodactyl Panel..."
bash <(curl -s https://pterodactyl-installer.se)
}

wings_install() {
echo "Installing Wings..."
bash <(curl -s https://pterodactyl-installer.se)
}

uninstall_tools() {
echo "Uninstalling panel/wings..."
}

blueprint_install() {
echo "Installing Blueprint + Themes..."
bash <(curl -s https://raw.githubusercontent.com/ShivakshChaudhary/blueprint-installer/main/blueprint-installer.sh)
}

cloudflare_setup() {
echo "Cloudflare Tunnel Setup..."
}

system_info() {
echo "System Information:"
neofetch
}

tailscale_install() {
curl -fsSL https://tailscale.com/install.sh | sh
tailscale up
}

database_setup() {
echo "Installing MySQL..."
apt update
apt install mysql-server -y
}

while true
do
clear
banner
menu

read -p "Select Option: " choice

case $choice in

1) panel_install ;;
2) wings_install ;;
3) uninstall_tools ;;
4) blueprint_install ;;
5) cloudflare_setup ;;
6) system_info ;;
7) tailscale_install ;;
8) database_setup ;;
0) exit ;;

*) echo "Invalid Option"; sleep 2 ;;

esac
done
