#!/bin/bash
export XDG_RUNTIME_DIR=/run/user/$(id -u)
export WAYLAND_DISPLAY=wayland-0
export MOZ_ENABLE_WAYLAND=1
exec >> /home/nvv/kiosk.log 2>&1
echo "$(date) Skript gestartet"

while true; do
  if ping -c 1 -W 5 nvv.de > /dev/null; then
    if pgrep -x firefox > /dev/null; then
      sleep 90
    else
      echo "$(date) starte firefox"
      firefox --profile /home/nvv/kiosk-profile --kiosk --private-window "DISPLAY_URL" >> /home/nvv/firefox.log 2>&1 &
      sleep 30
    fi
  else
    echo "$(date) kein Netz"
    sleep 10
  fi
done
