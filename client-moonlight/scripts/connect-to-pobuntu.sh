#!/bin/bash
# Moonlight Connection Script for Power-Ubuntu Clients

set -euo pipefail

# Default host (can be overridden)
POBUNTU_HOST="${POBUNTU_HOST:-192.168.1.100}"

echo "=== Moonlight Connection zu Power-Ubuntu ==="
echo "Host: $POBUNTU_HOST"

# Check if Moonlight is installed
if ! command -v moonlight &> /dev/null; then
    echo "Moonlight nicht gefunden. Installiere..."
    if command -v flatpak &> /dev/null; then
        flatpak install -y flathub com.moonlight_stream.Moonlight
        MOONLIGHT_CMD="flatpak run com.moonlight_stream.Moonlight"
    elif command -v apt &> /dev/null; then
        sudo apt install -y moonlight-qt
        MOONLIGHT_CMD="moonlight-qt"
    else
        echo "Bitte Moonlight manuell installieren"
        exit 1
    fi
else
    MOONLIGHT_CMD="moonlight"
fi

# Pair if not already paired
echo "Prüfe Pairing-Status..."
if ! $MOONLIGHT_CMD list "$POBUNTU_HOST" &> /dev/null; then
    echo "Pairing erforderlich..."
    $MOONLIGHT_CMD pair "$POBUNTU_HOST"
fi

# List available apps
echo ""
echo "Verfügbare Anwendungen:"
$MOONLIGHT_CMD list "$POBUNTU_HOST"

echo ""
echo "Verbinde mit: $MOONLIGHT_CMD stream $POBUNTU_HOST <APP-NAME>"
