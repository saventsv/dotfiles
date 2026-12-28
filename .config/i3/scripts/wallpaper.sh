#!/usr/bin/env bash

# WALLPAPER_DIR="$HOME/dotfiles/wallpapers"
#
# WALLPAPER=$(find "$WALLPAPER_DIR" -type f | sort)
#
# # Display filenames without their full paths
# SELECTED=$(printf '%s\n' "$WALLPAPER" |
#   xargs -d '\n' -n 1 basename |
#   rofi -dmenu -i -p "Wallpaper")
#
# [[ -z "$SELECTED" ]] && exit 0
#
# # Resolve the selected filename to its full path
# FULL_PATH=$(find "$WALLPAPER_DIR" -type f \
#   -iname "$SELECTED" -print -quit)
#
# [[ -z "$FULL_PATH" ]] && exit 1
#
# feh --bg-fill "$FULL_PATH"

set -euo pipefail

WALLPAPER_DIR="$HOME/Pictures/wallpapers/"

# Collect image files as paths relative to WALLPAPER_DIR (handles spaces & subdirs)
mapfile -d '' -t WALLPAPERS < <(
  find "$WALLPAPER_DIR" -type f \
    \( -iname '*.jpg' -o -iname '*.jpeg' -o -iname '*.png' -o -iname '*.webp' \) \
    -printf '%P\0' | sort -z
)

(( ${#WALLPAPERS[@]} > 0 )) || exit 0

SELECTED=$(printf '%s\n' "${WALLPAPERS[@]}" | rofi -dmenu -i -p "Wallpaper")
[[ -z "${SELECTED:-}" ]] && exit 0

FULL_PATH="$WALLPAPER_DIR/$SELECTED"
[[ -f "$FULL_PATH" ]] || exit 1

feh --bg-fill "$FULL_PATH"
