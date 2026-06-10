# ☢️ DOOMSDAY KIT: PC

> The self-hosted, Docker-powered offline command center. Inspired by Project N.O.M.A.D.

[![License: MIT](https://img.shields.io/badge/License-MIT-green.svg)](LICENSE)
[![Platform](https://img.shields.io/badge/platform-Docker%20%7C%20Linux%20%7C%20Windows-lightgrey)]()

---

## What is this?

DOOMSDAY KIT: PC is a robust, self-hosted Docker orchestration suite. 
Designed for a stationary PC or homelab, it manages hundreds of gigabytes of offline resources, powerful local AI models, and portable emergency software.

Once installed, it acts as a local intranet gateway. Any device connected to your local WiFi/LAN can access Wikipedia, Kolibri, the Command Center Dashboard, and LLMs entirely without the outside internet.

## Included Services

-  **Local AI** — Ollama running Gemma 3 4B + Qdrant Vector DB for document RAG.
-  **Kiwix Serve** — Wikipedia (99GB), Project Gutenberg (60GB), iFixit (5GB).
-  **Kolibri Server** — Complete Khan Academy offline.
-  **Tileserver GL** — Full global map routing via ProtoMaps (.pmtiles).
-  **Portable Software Library** — LibreOffice, KeePass, VLC, Notepad++, Syncthing.
-  **Command Center UI** — Central dashboard (Port `8080`).

## Installation

### Linux / Mac
```bash
git clone https://github.com/anonyme-afk/DOOMSDAY-KIT
cd doomsday-kit-pc
chmod +x install.sh
./install.sh
```

### Windows
```powershell
git clone https://github.com/anonyme-afk/DOOMSDAY-KIT
cd doomsday-kit-pc
.\install.ps1
```

Access the Command Center at `http://localhost:8080`.
