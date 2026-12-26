#!/usr/bin/env bash
set -euo pipefail

SRC_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
DEST_DIR="${HOME}/.config/omarchy/plugins/io.github.robbieuk1.antigravity"

mkdir -p "$DEST_DIR"
cp "$SRC_DIR/manifest.json" "$DEST_DIR/manifest.json"
cp "$SRC_DIR/BarWidget.qml" "$DEST_DIR/BarWidget.qml"
cp "$SRC_DIR/antigravity.svg" "$DEST_DIR/antigravity.svg"
install -m 0755 "$SRC_DIR/launch-antigravity" "$DEST_DIR/launch-antigravity"
install -m 0755 "$SRC_DIR/fetch-usage" "$DEST_DIR/fetch-usage"

omarchy plugin validate "$DEST_DIR"
omarchy bar put io.github.robbieuk1.antigravity --section right --index 99
echo "Installed io.github.robbieuk1.antigravity to $DEST_DIR and added it to the end of the right Omarchy bar."
