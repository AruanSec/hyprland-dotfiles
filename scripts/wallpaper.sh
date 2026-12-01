#!/usr/bin/env bash
WALL_DIR="$HOME/Pictures/wallpapers"
HYPRPAPER_CONF="$HOME/.config/hypr/hyprpaper.conf"
HYPRLOCK_CONF="$HOME/.config/hypr/hyprlock.conf"

# Build the rofi list: filename, with the image itself as the icon
choice=$(
  find "$WALL_DIR" -maxdepth 1 -type f \
    \( -iname '*.png' -o -iname '*.jpg' -o -iname '*.jpeg' -o -iname '*.webp' \) \
    | sort | while read -r f; do
        printf '%s\0icon\x1f%s\n' "$(basename "$f")" "$f"
      done \
    | rofi -dmenu -show-icons -theme ~/.config/rofi/wallpaper.rasi -p "wallpaper"
)

[ -z "$choice" ] && exit 0
path="$WALL_DIR/$choice"

# Rewrite hyprpaper config (newer block syntax)
cat > "$HYPRPAPER_CONF" <<EOF
wallpaper {
    monitor =
    path = $path
    fit_mode = cover
}
EOF

# Keep the lock screen background in sync
sed -i "s|^\(\s*path = \).*|\1$path|" "$HYPRLOCK_CONF"

# Apply now
pkill hyprpaper
hyprpaper &
disown
