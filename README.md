# DOOMSDAY KIT: Dual-Platform Offline Survival System

![Doomsday Kit Banner](./public/banner.png) *(Placeholder for standard project banner)*

**DOOMSDAY KIT** is a comprehensive, open-source software stack designed to guarantee access to human knowledge, communication arrays, and artificial intelligence when all traditional infrastructure collapses. 

When the grid fails and the internet goes dark, your data survives.

## Architecture & Repositories

This mono-repo is split into two complementary platforms ensuring both mobility and base-camp operations:

### 1. DOOMSDAY KIT: MOBILE (`/doomsday-mobile`)

A resilient Flutter application built to run completely offline on iOS and Android devices. It bootstraps essential survival databases onto your device before a crisis occurs.

* **Framework:** Flutter / Dart
* **AI Engine:** Gemma 3 1B executing entirely on-device via MediaPipe. No internet required.
* **Curated Offline Assets:**
  * Complete core Wikipedia and Wiktionary via offline ZIM rendering.
  * Medical manuals, field survival guides, and engineering documentation.
  * Protocol maps downloaded dynamically based on selected geographic regions.
* **Smart Orchestration:** Resumable background downloads and local verification.

### 2. DOOMSDAY KIT: PC (`/doomsday-pc`)

A robust local command center optimized for Homelabs, local mesh networks, or bunker-deployed hardware. Uses Docker Compose to orchestrate massive knowledge bases and heavy AI tasks.

* **Orchestration:** Docker & Docker Compose
* **AI Engine:** Local Llama 3 / Gemma 3 4B accessed via Ollama with Qdrant Vector DB for Retrieval-Augmented Generation (RAG).
* **Massive Content Hosting:**
  * Kiwix Serve serving the entirety of English Wikipedia (99GB+).
  * Kolibri bridging offline educational modules and survival simulations.
  * Tileserver-GL serving planetary-scale map layers for local mesh clients.
* **Dashboard:** Node.js / React localized orchestration interface.

---

## Deployment & Setup

### Preparation
1. **Download or Export this repository** locally.
2. Ensure you have high-capacity storage available (at least `256GB` recommended for full PC node deployment).

### Mobile
1. Open `/doomsday-mobile` in your Flutter IDE (VS Code or Android Studio).
2. Fetch dependencies: `flutter pub get`.
3. Build for Android or iOS: `flutter build apk` or `flutter build ios`.
4. Deploy to your mobile device and launch to initiate the survival cache pull.

### PC / Basecamp
1. Navigate to the `/doomsday-pc` directory.
2. Ensure Docker Desktop or Docker Compose is installed.
3. Run the orchestration script:
   - Windows: `./install.ps1`
   - Linux / macOS: `bash ./install.sh`
4. The system will stand up the stack and expose the command dashboard on `http://localhost`.

---

## Technical Audits & Security
This stack relies purely on localized compute. At no point post-setup will telemetry, tracking, or network pingbacks operate. You have absolute sovereignty over your survival data.

## Licensing
This project is released under the **MIT License**. Third-party survival datasets, AI models, and APKs maintain their respective open-source or permissive licenses.
