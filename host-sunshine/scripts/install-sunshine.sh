#!/bin/bash
# Sunshine Installation Script for Power-Ubuntu (PoBuntu)

set -euo pipefail

echo "=== Sunshine Installation für Power-Ubuntu ==="

# Detect GPU
if lspci | grep -i nvidia > /dev/null; then
    GPU_TYPE="nvidia"
    ENCODER="nvenc"
elif lspci | grep -i amd > /dev/null; then
    GPU_TYPE="amd"
    ENCODER="vaapi"
else
    GPU_TYPE="software"
    ENCODER="software"
fi

echo "Erkannte GPU: $GPU_TYPE (Encoder: $ENCODER)"

# Install Sunshine
echo "Installiere Sunshine..."
if command -v apt &> /dev/null; then
    # Debian/Ubuntu
    wget -qO- https://apt.lizardbyte.dev/sunshine.gpg.key | sudo gpg --dearmor -o /etc/apt/trusted.gpg.d/sunshine.gpg
    echo "deb [arch=amd64] https://apt.lizardbyte.dev/stable/ubuntu jammy main" | sudo tee /etc/apt/sources.list.d/sunshine.list
    sudo apt update
    sudo apt install -y sunshine
fi

# Configure firewall
echo "Konfiguriere Firewall..."
sudo ufw allow 47984:48010/tcp
sudo ufw allow 47998:48010/udp

# Create config directory
mkdir -p ~/.config/sunshine

# Copy template configs
SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
cp "$SCRIPT_DIR/../sunshine.conf.template" ~/.config/sunshine/sunshine.conf
cp "$SCRIPT_DIR/../apps.json.template" ~/.config/sunshine/apps.json

# Set encoder based on GPU
sed -i "s/encoder = nvenc/encoder = $ENCODER/" ~/.config/sunshine/sunshine.conf

# Enable autostart
echo "Aktiviere Autostart..."
mkdir -p ~/.config/autostart
cat > ~/.config/autostart/sunshine.desktop << EOF
[Desktop Entry]
Type=Application
Name=Sunshine
Exec=sunshine
Hidden=false
NoDisplay=false
X-GNOME-Autostart-enabled=true
EOF

echo ""
echo "=== Installation abgeschlossen ==="
echo "1. Öffne https://localhost:47990 im Browser"
echo "2. Setze Admin-Passwort"
echo "3. Verbinde mit Moonlight-Client"
