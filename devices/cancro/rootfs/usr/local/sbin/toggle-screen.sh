#!/bin/sh
# Toggle display backlight (volume-up key handler)
BL=/sys/class/backlight/backlight/brightness
CUR=$(cat $BL 2>/dev/null || echo 0)
if [ "$CUR" -le 16 ]; then
    echo 2048 > $BL
else
    echo 0 > $BL
fi
