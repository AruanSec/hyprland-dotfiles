#!/usr/bin/env bash
WALL_DIR="$HOME/Pictures/Wallpapers"
HYPRPAPER_CONF="$HOME/.config/hypr/hyprpaper.conf"
HYPRLOCK_CONF="$HOME/.config/hypr/hyprlock.conf"

choice=$(
  find "$WALL_DIR" -maxdepth 1 -type f \
    \( -iname '*.png' -o -iname '*.jpg' -o -iname '*.jpeg' -o -iname '*.webp' \) \
    | sort | while read -r f; do
        printf '%s\0icon\x1f%s\n' "$(basename "$f")" "$f"
      done \
    | rofi -dmenu -show-icons -p "wallpaper"
)

[ -z "$choice" ] && exit 0
path="$WALL_DIR/$choice"

# One block per connected monitor (eDP-1, HDMI-A-1, ...)
: > "$HYPRPAPER_CONF"
for mon in $(hyprctl monitors | awk '/^Monitor/ {print $2}'); do
  cat >> "$HYPRPAPER_CONF" <<EOF
wallpaper {
    monitor = $mon
    path = $path
}

EOF
done

# Keep the lock screen background in sync
sed -i "s|^\(\s*path = \).*|\1$path|" "$HYPRLOCK_CONF"

# Apply now
pkill hyprpaper
hyprpaper &
disown
