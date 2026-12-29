#!/bin/sh
# SPDX-License-Identifier: AGPL-3.0-or-later
# Installs Gnome File Transferitor system-wide (run as root).
set -e
cd "$(dirname "$0")"

install -Dm755 gnome-file-transferitor /usr/local/bin/gnome-file-transferitor
install -Dm644 gnome-file-transferitor.desktop /usr/share/applications/gnome-file-transferitor.desktop
install -Dm644 gnome-file-transferitor.svg /usr/share/icons/hicolor/scalable/apps/gnome-file-transferitor.svg

# The Quick Settings tile (a GNOME Shell extension; enable it from the app
# or `gnome-extensions enable gnome-file-transferitor@manoel26`, after a
# session restart the first time).
EXT=shell-extension/gnome-file-transferitor@manoel26
install -Dm644 "$EXT/metadata.json" "/usr/share/gnome-shell/extensions/gnome-file-transferitor@manoel26/metadata.json"
install -Dm644 "$EXT/extension.js" "/usr/share/gnome-shell/extensions/gnome-file-transferitor@manoel26/extension.js"

command -v update-desktop-database >/dev/null && update-desktop-database /usr/share/applications 2>/dev/null || true
command -v gtk-update-icon-cache >/dev/null && gtk-update-icon-cache -q /usr/share/icons/hicolor 2>/dev/null || true

echo "Gnome File Transferitor installed (look in the app grid)."
