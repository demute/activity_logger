#!/bin/bash
for i in {1..28}; do
  ip=$(/usr/sbin/ipconfig getifaddr en0);
  if [ "$ip" -a "${ip/.*}" != "192" ]; then
    /usr/sbin/networksetup -setairportpower en0 off
    echo "$(date): killed hotspot"
  fi
  /bin/sleep 2
done
