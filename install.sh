#!/usr/bin/env bash
set -e
if command -v pacman >/dev/null 2>&1; then sudo pacman -S --needed --noconfirm python python-pyqt6
elif command -v apt-get >/dev/null 2>&1; then sudo apt-get update && sudo apt-get install -y python3 python3-pyqt6
elif command -v dnf >/dev/null 2>&1; then sudo dnf install -y python3 python3-pyqt6
fi
sudo install -Dm755 bastion-center /usr/bin/bastion-center
sudo install -Dm644 bastion-center.svg /usr/share/icons/hicolor/scalable/apps/bastion-center.svg
mkdir -p "$HOME/.local/share/applications"
printf "[Desktop Entry]\nType=Application\nName=Bastion Security Center\nExec=/usr/bin/bastion-center\nIcon=bastion-center\nCategories=System;Security;\n" > "$HOME/.local/share/applications/bastion-center.desktop"
