#!/bin/bash
# Replaces hyprlock: blurred + dimmed wallpaper with clock. Needs i3lock-color (AUR) for the clock flags.
img=~/.cache/i3lock-bg.png
res=$(xrandr | awk '/\*/{print $1; exit}')
if [ ! -f "$img" ] || [ ~/.config/hypr/wallpaper.jpg -nt "$img" ]; then
  magick ~/.config/hypr/wallpaper.jpg -resize "${res}^" -gravity center -extent "$res" \
    -blur 0x8 -brightness-contrast -40x0 "$img"
fi

i3lock -n -i "$img" --fill \
  --clock --time-str="%-I:%M" --date-str="%A, %B %d" \
  --time-font="JetBrainsMono Nerd Font:style=Bold" --date-font="JetBrainsMono Nerd Font" \
  --time-size=120 --date-size=25 \
  --time-color=d8dee9b3 --date-color=d8dee9b3 \
  --inside-color=ffffff1a --ring-color=00000000 --line-uses-inside \
  --keyhl-color=d8dee9cc --bshl-color=bf616acc --separator-color=00000000 \
  --insidever-color=ffffff1a --ringver-color=00000000 \
  --insidewrong-color=bf616a33 --ringwrong-color=00000000 \
  --verif-text="" --wrong-text="" --noinput-text="" \
  --radius=40 --ind-pos="x+w/2:y+h/2+210"
