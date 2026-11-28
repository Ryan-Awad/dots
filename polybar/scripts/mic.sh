#!/bin/bash
# Mic volume for polybar (waybar's pulseaudio#mic equivalent)
print_mic() {
    out=$(wpctl get-volume @DEFAULT_AUDIO_SOURCE@ 2>/dev/null) || { echo ""; return; }
    if [[ $out == *MUTED* ]]; then
        echo " "
    else
        vol=$(awk '{printf "%d", $2 * 100 + 0.5}' <<< "$out")
        echo " $vol%"
    fi
}

print_mic
pactl subscribe 2>/dev/null | grep --line-buffered -E "'change' on (source|server)" | while read -r _; do
    print_mic
done
