#!/bin/bash
# Launch polybar on every monitor (called from i3 via exec_always)

polybar-msg cmd quit >/dev/null 2>&1 || killall -q polybar
while pgrep -u "$UID" -x polybar >/dev/null; do sleep 0.2; done

# hwmon index isn't stable across boots, resolve it at launch
HWMON_PATH=$(ls /sys/devices/platform/coretemp.0/hwmon/hwmon*/temp1_input 2>/dev/null | head -n1)
export HWMON_PATH

for m in $(polybar --list-monitors | cut -d: -f1); do
    MONITOR=$m polybar main >>/tmp/polybar.log 2>&1 &
done
