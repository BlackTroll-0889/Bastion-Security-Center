#!/usr/bin/env bash
set -euo pipefail
mkdir -p release_pkgs
BIN_MAIN="dist/bastion-center"
BIN_RADAR="dist/bastion-live-radar"
[ -f "$BIN_MAIN" ] && [ -f "$BIN_RADAR" ] || { echo "Build dist/bastion-center and dist/bastion-live-radar first"; exit 1; }

DEB_DIR="build/deb_pkg"
rm -rf "$DEB_DIR"
mkdir -p "$DEB_DIR/DEBIAN" "$DEB_DIR/usr/bin" "$DEB_DIR/usr/share/applications" "$DEB_DIR/usr/share/icons/hicolor/scalable/apps"
cp "$BIN_MAIN" "$DEB_DIR/usr/bin/bastion-center"
cp "$BIN_RADAR" "$DEB_DIR/usr/bin/bastion-live-radar"
chmod 755 "$DEB_DIR/usr/bin/bastion-center" "$DEB_DIR/usr/bin/bastion-live-radar"

cat << 'CTRL' > "$DEB_DIR/DEBIAN/control"
Package: bastion-security-center
Version: 1.0.0
Section: admin
Priority: optional
Architecture: amd64
Depends: libc6, libgl1, libegl1, libxkbcommon0, libdbus-1-3, iproute2
Maintainer: Black Troll AI <bastionsecc@proton.me>
Description: Bastion Security Center — Black Troll AI Edition
 Linux System Security Audit, Hardening & Live Network Radar powered by PyQt6.
CTRL

cp bastion-center.svg "$DEB_DIR/usr/share/icons/hicolor/scalable/apps/bastion-center.svg"

cat << 'DESK' > "$DEB_DIR/usr/share/applications/bastion-center.desktop"
[Desktop Entry]
Type=Application
Name=Bastion Security Center
Comment=Linux Security Audit & Live Radar — Black Troll AI Edition
Exec=/usr/bin/bastion-center
Icon=bastion-center
Terminal=false
Categories=System;Security;
DESK

if command -v dpkg-deb >/dev/null 2>&1; then
    dpkg-deb --root-owner-group --build "$DEB_DIR" "release_pkgs/bastion-security-center_1.0.0_amd64.deb"
    echo "Created: release_pkgs/bastion-security-center_1.0.0_amd64.deb"
fi

TAR_DIR="build/Bastion-Security-Center-Linux-x86_64"
rm -rf "$TAR_DIR"
mkdir -p "$TAR_DIR"
cp "$BIN_MAIN" "$BIN_RADAR" bastion-center.svg "$TAR_DIR/"
[ -f install.sh ] && cp install.sh "$TAR_DIR/"
[ -f README.md ] && cp README.md "$TAR_DIR/"
[ -f BASTION_DLYA_NOVACHKIV_UA.txt ] && cp BASTION_DLYA_NOVACHKIV_UA.txt "$TAR_DIR/"
tar -czf "release_pkgs/Bastion-Security-Center-v1.0-Linux-x86_64.tar.gz" -C build "Bastion-Security-Center-Linux-x86_64"
echo "Created: release_pkgs/Bastion-Security-Center-v1.0-Linux-x86_64.tar.gz"
