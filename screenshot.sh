#!/bin/bash
export DISPLAY=:0
export XAUTHORITY=$(ps -C Xorg -o args= | grep -o '\-auth [^ ]*' | awk '{print $2}')

cd /home/nvv || exit 1
rm -f screenshot.png
grim -t png screenshot.png || exit 1

{
  /usr/sbin/ifconfig wg6 | grep 'inet'
  /usr/sbin/ifconfig eth0 | grep 'inet'
} > message.txt

mpack -s "$HOSTNAME" -d message.txt screenshot.png auskunft@nvv.de