#!/bin/bash

THEME_NAME="spinning-fish"
THEME_DIR="/usr/share/plymouth/themes/$THEME_NAME"

echo "Installing $THEME_NAME..."

# Create directory and copy files
sudo mkdir -p "$THEME_DIR"
sudo cp -r "$THEME_NAME/"* "$THEME_DIR/"

# Set theme and rebuild initramfs
if command -v plymouth-set-default-theme &> /dev/null; then
    sudo plymouth-set-default-theme -R "$THEME_NAME"
    echo "Done! Initramfs updated."
else
    echo "Error: plymouth not found. Please install it first."
fi
