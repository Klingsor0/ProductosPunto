#!/bin/bash

killall -q polybar

while pgrep -u $UID -x polibar >/dev/null; do sleep 1; done

polybar top &
polybar top-external &
# Launch polybar on each connected monitor
if type "xrandr"; then
  for m in $(xrandr --query | grep " connected" | cut -d" " -f1); do
    MONITOR=$m polybar top-external &
  done
else
  polybar top &
fi
