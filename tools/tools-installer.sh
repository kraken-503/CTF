#!/bin/sh
echo "[*] Updating system..."
sudo apt update && sudo apt upgrade -y
echo "[*] Installing prerequisites..."
sudo apt install nmap gobuster burpsuite ssh exploitdb steghide stegseek exiftool curl wget gnupg2 -y
set -e

echo "[*] Installing prerequisites..."

echo "[*] Downloading Metasploit installer script..."
curl https://raw.githubusercontent.com/rapid7/metasploit-framework/master/scripts/msfinstall > msfinstall

echo "[*] Making installer executable..."
chmod +x msfinstall

echo "[*] Running installer..."
sudo ./msfinstall

echo "[*] Cleaning up..."
rm msfinstall

echo "[*] Installation complete!"

