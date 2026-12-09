#!/bin/sh
# Toggle display backlight (volume-up key handler)
# Backlight is pm8941 wled: max_brightness = 15 (raw levels) — writing
# out-of-range values (e.g. 2048) fails silently, so use 15 for full on.
BL=/sys/class/backlight/backlight/brightness
CUR=$(cat "$BL" 2>/dev/null || echo 0)
if [ "$CUR" -eq 0 ]; then
    echo 15 > "$BL"
else
    echo 0 > "$BL"
fi
