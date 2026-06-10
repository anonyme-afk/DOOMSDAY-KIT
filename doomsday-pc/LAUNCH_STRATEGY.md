# GitHub Launch Assets - PC Edition

**Repository Description (max 160 chars):**
Docker-powered offline survival command center. Self-host Wikipedia, Ollama AI, maps, and education servers on your local LAN. Ready for the blackout.

**GitHub Topics:**
`docker` `survival` `self-hosted` `ollama` `kiwix` `emergency` `homelab` `offline-first` `doomsday` `nomad`

---

**Reddit Post (for r/selfhosted, r/preppers, r/homelab):**

**Title:** DOOMSDAY KIT: PC - A one-command Docker compose for an entirely offline intranet command center

Hey everyone,

I previously shared the mobile version of DOOMSDAY KIT. Today I'm releasing DOOMSDAY KIT: PC.
It's inspired by Project N.O.M.A.D but streamlined into a single Docker-compose deployment you can run on any Windows/Linux PC.

With one script (`install.sh`), it stands up:
- Ollama (running Gemma 3 4B entirely locally) + Qdrant for RAG
- Kiwix Serve (Hosting the 99GB Wikipedia, iFixit, Project Gutenberg)
- Kolibri Server (Khan Academy offline)
- Tileserver-GL (World map routing offline via ProtoMaps)
- A Node/React Command Center Dashboard on port `8080` to manage it all.

Any device on your WiFi can access these tools, even if the ISP goes down.
It also manages downloading a suite of portable software (LibreOffice, VLC, Syncthing) for emergency USB drives.

GitHub: [https://github.com/anonyme-afk/DOOMSDAY-KIT]

Would love to hear what other Docker containers you consider "essential" for an offline homelab.
