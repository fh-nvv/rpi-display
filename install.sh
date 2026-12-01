#!/bin/bash
sudo apt update
sudo apt dist-upgrade -y
sudo apt install firefox firefox-l10n-de wireguard openbox mosquitto-clients mpack ssmtp resolvconf raindrop wtype -y

# Autostart für NVV unter labwc (Wayland)
mkdir -p ~/.config/labwc
if [ ! -f ~/.config/labwc/autostart ]; then
    cp /etc/xdg/labwc/autostart ~/.config/labwc/autostart 2>/dev/null || touch ~/.config/labwc/autostart
fi
grep -q 'nvv-start' ~/.config/labwc/autostart || cat >> ~/.config/labwc/autostart <<'EOF'

# nvv-start
/home/nvv/mqtt.sh &
/home/nvv/kiosk-wayland.sh &
EOF

# Ersetzt das Cursor-Theme mit einem leeren Cursor-Theme
mkdir -p ~/.config/labwc
grep -q XCURSOR_THEME ~/.config/labwc/environment 2>/dev/null || echo "XCURSOR_THEME=blank" >> ~/.config/labwc/environment

# swaps placeholders for values in display.conf
display_name_param=$1

# formats the url, & is used in regex
display_url_param=$(echo "$2" | sed 's|&|\\&|g')

sed -i "s|DISPLAY_NAME|$display_name_param|g" check_refresh.sh
sed -i "s|DISPLAY_URL|$display_url_param|g" kiosk-wayland.sh
