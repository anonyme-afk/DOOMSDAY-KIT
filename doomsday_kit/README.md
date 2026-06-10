# ☢️ DOOMSDAY KIT

> The offline survival system for your secondary phone. Silent. Automatic. Ready before you need it.

[![License: MIT](https://img.shields.io/badge/License-MIT-green.svg)](LICENSE)
[![Platform](https://img.shields.io/badge/platform-Android%20%7C%20iOS-lightgrey)]()
[![Status](https://img.shields.io/badge/status-alpha-orange)]()

---

## What is this?

DOOMSDAY KIT is a background app you install on a **secondary phone** and forget about.
It silently downloads and updates a complete offline survival library — Wikipedia,
medical references, survival guides, and a local AI model — so that the day internet
disappears, you're not starting from zero.

War. Natural disaster. Grid collapse. Internet blackout.
When it happens, this phone becomes your encyclopedia, your doctor, and your advisor.

---

## Features

- 🤖 **Local AI (Gemma 3)** — Ask questions, analyze wounds from photos, identify plants. Works 100% offline.
- 📚 **Wikipedia offline** — Full Simple English Wikipedia via Kiwix
- 🏥 **Medical reference** — First aid, triage, Where There Is No Doctor
- 🌿 **Survival guides** — US Army FM 21-76, water purification, shelter, fire, edible plants
- 🔄 **Auto-updates** — Checks for new versions daily. Major update? Old version deleted, new one downloaded automatically.
- 📡 **WiFi-only mode** — Never burns your mobile data
- 🔋 **Battery-aware** — Skips sync if battery < 20%
- 📦 **Resumable downloads** — 2GB download interrupted? Picks up where it stopped.

---

## What gets downloaded

| Resource | Size | Source | License |
|---|---|---|---|
| Wikipedia Simple English | ~890 MB | Kiwix / Wikimedia | CC BY-SA |
| Wikibooks | ~300 MB | Kiwix / Wikimedia | CC BY-SA |
| WikiHow | ~200 MB | Kiwix | See source |
| MedlinePlus Medical Reference | ~150 MB | US NLM | Public Domain |
| US Army Survival Manual FM 21-76 | ~15 MB | US Gov | Public Domain |
| Where There Is No Doctor | ~25 MB | Hesperian | CC BY-NC-SA |
| Gemma 3 1B AI Model (INT4) | ~1.2 GB | Google / MediaPipe | Gemma Terms |
| Edible Plants Guide (regional) | ~50 MB | Various open sources | Various |
| iFixit Repair Guides | ~5 GB | Kiwix / iFixit | CC BY-NC-SA |
| Project Gutenberg (Mini) | ~5 GB | Kiwix / Gutenberg | Public Domain |
| Kolibri + Khan Academy | ~8.5 GB | Learning Equality | Various |
| CyberChef Offline | ~25 MB | GCHQ | Apache 2.0 |
| Organic Maps / OsmAnd Data | ~1.5 GB | OpenStreetMap | ODbL |
| Stack Overflow (Optional) | ~50 GB | Kiwix / SO | CC BY-SA |
| Meshtastic APK | ~35 MB | Meshtastic | GPLv3 |
| Briar APK | ~20 MB | Briar Project | GPLv3 |
| AnkiDroid + Survival Deck | ~150 MB | AnkiDroid | GPLv3 |

**Total (default core): ~3 GB** — fits on any phone with 8GB+ storage.
*(Optional education & extended resources: ~20GB+)*

---

## Architecture

```
[manifest.json on GitHub Pages]
         │
         ▼ (check every 24h)
[DOOMSDAY KIT app]
    │
    ├── ManifestService    ← version comparison
    ├── DownloadService    ← resumable, SHA256 verified
    ├── StorageService     ← cleanup, versioning
    ├── UpdateScheduler    ← background WorkManager task
    └── AIService          ← Gemma 3 via MediaPipe
         │
         ▼ (offline, always available)
    ┌────────────────────────────┐
    │  ZIM files (Kiwix reader)  │
    │  Survival HTML guides      │
    │  Gemma 3 1B model          │
    └────────────────────────────┘
```

---

## Getting Started

```bash
git clone https://github.com/anonyme-afk/DOOMSDAY-KIT
cd doomsday-kit
flutter pub get
flutter run
```

Requires Flutter 3.19+, Android SDK 21+ or iOS 14+.

---

## Roadmap

- [x] V1 — Android + iOS app, auto-update system, Kiwix reader, Gemma 3 offline AI
- [ ] V2 — Desktop (Windows/Linux/Mac), larger models, P2P offline sync between devices
- [ ] V3 — HAM radio guides, offline maps, community content packs

---

## Contributing

See [CONTRIBUTING.md](CONTRIBUTING.md). Content suggestions welcome — open an issue with the `content-request` label.

---

## Disclaimer

This project downloads publicly available, open-licensed educational content.
It is intended for emergency preparedness only.
The AI model and medical content are not a substitute for professional medical advice.

---

## License

MIT — do whatever you want with it. Stay safe.
