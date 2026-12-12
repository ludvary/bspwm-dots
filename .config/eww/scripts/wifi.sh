#!/usr/bin/env bash

# grab display env from the running i3 session
# export DISPLAY="${DISPLAY:-:0}"
# eval $(grep -z DBUS_SESSION_BUS_ADDRESS \
#     /proc/$(pgrep -u "$USER" i3 | head -1)/environ \
#     | tr '\0' '\n')

chosen=$(
    nmcli -t -f SSID dev wifi | sed '/^$/d' | uniq | rofi -dmenu -i -p "WiFi"
)
[ -z "$chosen" ] && exit

# already saved -> just bring it up, no password needed
if nmcli -g NAME connection show | grep -Fxq "$chosen"; then
    nmcli connection up id "$chosen"
    exit
fi

# new network: ask for a password unless it's open
security=$(nmcli -t -f SSID,SECURITY dev wifi | awk -F: -v s="$chosen" '$1 == s { print $2; exit }')
if [ -n "$security" ] && [ "$security" != "--" ]; then
    pass=$(rofi -dmenu -password -l 0 -p "Password for $chosen")
    [ -z "$pass" ] && exit
    result=$(nmcli device wifi connect "$chosen" password "$pass" 2>&1)
else
    result=$(nmcli device wifi connect "$chosen" 2>&1)
fi

# on failure nmcli still saves a profile; remove it so the next try asks again
if [ $? -ne 0 ]; then
    nmcli connection delete id "$chosen" >/dev/null 2>&1
    notify-send "WiFi" "Couldn't connect to $chosen: $result"
fi
