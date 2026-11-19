#!/bin/bash
exec >> /home/nvv/kiosk.log 2>&1
echo "$(date) Skript gestartet"

xset -dpms
xset s off
xset s noblank
unclutter &
matchbox-window-manager &

while true; do
  if ping -c 1 -W 5 nvv.de > /dev/null; then
    if pgrep -x firefox-esr > /dev/null || pgrep -x firefox > /dev/null; then
      sleep 90
    else
      echo "$(date) starte firefox"
      firefox "DISPLAY_URL" --kiosk --private-window >> /home/nvv/firefox.log 2>&1 &
      sleep 30
    fi
  else
    echo "$(date) kein Netz"
    sleep 10
  fi
done