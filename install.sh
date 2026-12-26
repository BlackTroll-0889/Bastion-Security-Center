#!/usr/bin/env bash
set -euo pipefail

echo "⚡ Встановлення Bastion Security Center — Black Troll AI Edition..."

if command -v pacman >/dev/null 2>&1; then
    sudo pacman -S --needed --noconfirm python python-pyqt6
elif command -v apt-get >/dev/null 2>&1; then
    sudo apt-get update && sudo apt-get install -y python3 python3-pyqt6
elif command -v dnf >/dev/null 2>&1; then
    sudo dnf install -y python3 python3-pyqt6
elif command -v zypper >/dev/null 2>&1; then
    sudo zypper install -y python3 python3-qt6
else
    echo "⚠️ Менеджер пакунків не розпізнано автоматично."
    echo "Переконайтеся, що у системі встановлено Python 3 та PyQt6:"
    if ! python3 -c "import PyQt6" >/dev/null 2>&1; then
        echo "❌ Помилка: Python 3 або PyQt6 не знайдено. Встановіть їх через менеджер пакунків вашого дистрибутиву та повторіть спробу."
        exit 1
    fi
fi

sudo install -Dm755 bastion-center /usr/bin/bastion-center
if [ -f bastion-live-radar ]; then
    sudo install -Dm755 bastion-live-radar /usr/bin/bastion-live-radar
fi
sudo install -Dm644 bastion-center.svg /usr/share/icons/hicolor/scalable/apps/bastion-center.svg

mkdir -p "$HOME/.local/share/applications"
cat << 'DESKTOP' > "$HOME/.local/share/applications/bastion-center.desktop"
[Desktop Entry]
Type=Application
Name=Bastion Security Center
Comment=Linux Security & Posture Audit Center — Black Troll AI Edition
Exec=/usr/bin/bastion-center
Icon=bastion-center
Terminal=false
Categories=System;Security;
DESKTOP

echo "✅ Bastion Security Center успішно встановлено! Запустіть командою: bastion-center"
