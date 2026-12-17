#!/usr/bin/env bash
dir="$HOME/Pictures/Screenshots"
mkdir -p "$dir"
file="$dir/Screenshot $(date +%Y-%m-%d-%H%M%S).png"

grim "$file" || exit 1

action=$(notify-send -i "$file" \
  --action="default=Open Image" \
  --action="folder=Open Folder" \
  "Full-screen screenshot saved" "$file")

case "$action" in
  default)
    xdg-open "$file" &
    ;;
  folder)
    xdg-open "$dir" &
    ;;
esac

