mkdir -p ~/.config

# Back up an existing Hyprland configuration.
if [ -e ~/.config/hypr ] && [ ! -L ~/.config/hypr ]; then
    mv ~/.config/hypr ~/.config/hypr.backup
fi

# Link the shared configuration.
ln -sfn ~/hyprland-dotfiles/hypr ~/.config/hypr