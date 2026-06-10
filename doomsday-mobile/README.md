# ☢️ DOOMSDAY KIT: MOBILE

> The offline survival system for your secondary phone. Silent. Automatic. Ready before you need it.

[![License: MIT](https://img.shields.io/badge/License-MIT-green.svg)](LICENSE)
[![Platform](https://img.shields.io/badge/platform-Android%20%7C%20iOS-lightgrey)]()

---

## What is this?

DOOMSDAY KIT: MOBILE is a background application for your secondary mobile device (Android/iOS). 
It automatically fetches and updates a strictly-curated repository of offline survival resources: ZIM encyclopedias, survival manuals, offline tools, communication APKs, and a local AI model (Gemma 3).

When disaster strikes and the internet collapses, this phone acts as your encyclopedia, doctor, and advisor.

## Features

-  **Local AI (Gemma 3)** — Ask questions without internet via MediaPipe. 
-  **Encyclopedias** — Wikipedia, WikiHow, iFixit, MedlinePlus.
-  **Survival & Medical** — US Army FM 21-76, Where There Is No Doctor.
-  **Auto-updates** — Background sync via `WorkManager`. Resumable downloads via `Dio`.
-  **Offline Apps** — Trail Sense, KeePassDX, KOReader, Meshtastic.

## Installation

```bash
git clone https://github.com/anonyme-afk/DOOMSDAY-KIT
cd doomsday-kit-mobile
flutter pub get
flutter run
```
