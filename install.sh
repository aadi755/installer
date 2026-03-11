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
read -p "Press Enter to continue..."
}

wings_install() {
echo "Installing Wings..."
bash <(curl -s https://pterodactyl-installer.se)
read -p "Press Enter to continue..."
}

uninstall_tools() {
echo "Uninstall option not configured yet."
read -p "Press Enter to continue..."
}

blueprint_install() {
echo "Installing Blueprint..."
bash <(curl -s https://raw.githubusercontent.com/ShivakshChaudhary/blueprint-installer/main/blueprint-installer.sh)
read -p "Press Enter to continue..."
}

cloudflare_setup() {
echo "Cloudflare setup coming soon..."
read -p "Press Enter to continue..."
}

system_info() {

clear
echo "━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━"
echo "            System Information"
echo "━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━"
echo ""

if ! command -v fastfetch &> /dev/null
then

echo "Fastfetch not installed. Installing..."

apt update -y >/dev/null 2>&1

wget https://github.com/fastfetch-cli/fastfetch/releases/download/2.49.0/fastfetch-linux-amd64.deb >/dev/null 2>&1

mv fastfetch-linux-amd64.deb fastfetch.deb

apt install ./fastfetch.deb -y >/dev/null 2>&1

fi

fastfetch

echo ""
read -p "Press Enter to return to menu..."
}

tailscale_install() {

echo "Installing Tailscale..."

curl -fsSL https://tailscale.com/install.sh | sh

tailscale up

read -p "Press Enter to continue..."
}

database_setup() {

echo "Installing MySQL Database..."

apt update

apt install mysql-server -y

read -p "Press Enter to continue..."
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

*) echo "Invalid option"; sleep 2 ;;

esac

done
