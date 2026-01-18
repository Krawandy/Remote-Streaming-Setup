# Remote-Streaming-Setup

Sunshine/Moonlight Streaming-Konfiguration für das **Power-Ubuntu (PoBuntu)** System.

## Übersicht

Dieses Repository enthält alle Konfigurationen und Scripts für Low-Latency Game/Desktop-Streaming zwischen Power-Ubuntu Host und Clients.

## Struktur

```
Remote-Streaming-Setup/
├── host-sunshine/          # Server-seitige Sunshine-Konfiguration
│   ├── sunshine.conf       # Haupt-Konfiguration
│   ├── apps.json           # Anwendungs-Definitionen
│   └── scripts/            # Setup-Scripts
├── client-moonlight/       # Client-seitige Moonlight-Konfiguration
│   ├── moonlight.conf      # Client-Einstellungen
│   └── scripts/            # Verbindungs-Scripts
└── docs/                   # Dokumentation
```

## Quick Start

### Host (Power-Ubuntu Server)

```bash
# Sunshine installieren
sudo apt install sunshine

# Konfiguration kopieren
cp host-sunshine/sunshine.conf ~/.config/sunshine/sunshine.conf
cp host-sunshine/apps.json ~/.config/sunshine/apps.json

# Sunshine starten
sunshine
```

### Client (Moonlight)

```bash
# Moonlight installieren
flatpak install flathub com.moonlight_stream.Moonlight

# Mit Host verbinden
moonlight pair <HOST-IP>
```

## Netzwerk-Anforderungen

| Port | Protokoll | Verwendung |
|------|-----------|------------|
| 47984 | TCP | HTTPS Web UI |
| 47989 | TCP | HTTP Web UI |
| 48010 | TCP | RTSP |
| 47998-48000 | UDP | Video/Audio Stream |
| 48002 | UDP | Control |

## Power-Ubuntu Integration

Dieses Streaming-Setup ist Teil des **Monorep-PowerBuntu** Ökosystems:
- **Host:** Power-Ubuntu Desktop mit GPU (NVIDIA/AMD)
- **Clients:** Laptops, Tablets, andere Thin-Clients im Netzwerk

## Troubleshooting

### Kein Bild auf Client
1. Prüfe ob Sunshine läuft: `systemctl status sunshine`
2. Firewall-Ports freigeben: `sudo ufw allow 47984:48010/tcp && sudo ufw allow 47998:48010/udp`

### Hohe Latenz
1. Verwende Ethernet statt WLAN
2. Aktiviere Hardware-Encoding in Sunshine
3. Reduziere Auflösung/Bitrate in Moonlight

---

**Maintainer:** Krawandy  
**System:** Power-Ubuntu (PoBuntu)
