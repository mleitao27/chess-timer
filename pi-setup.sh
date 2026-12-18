#!/bin/sh
# Run once on the Pi (Raspberry Pi OS with desktop), next to index.html:
#   sh pi-setup.sh && sudo reboot
set -e

mkdir -p ~/chess-timer ~/.config/autostart
cp index.html ~/chess-timer/index.html

# Chromium is "chromium" on newer Pi OS, "chromium-browser" on older
BROWSER=$(command -v chromium || command -v chromium-browser)
[ -n "$BROWSER" ] || { echo "Chromium not found: sudo apt install chromium"; exit 1; }

cat > ~/.config/autostart/chess-timer.desktop <<EOF
[Desktop Entry]
Type=Application
Name=Chess timer
Exec=$BROWSER --kiosk --noerrdialogs --disable-infobars --disable-session-crashed-bubble --disable-pinch --overscroll-history-navigation=0 --password-store=basic --check-for-update-interval=31536000 file://$HOME/chess-timer/index.html
EOF

# Boot straight to the desktop, logged in, and never blank the screen
sudo raspi-config nonint do_boot_behaviour B4
sudo raspi-config nonint do_blanking 1

echo "Done. Reboot with: sudo reboot"
