import React, { Suspense } from 'react';
import Hologram from './components/Hologram';
import { motion } from 'motion/react';

const FadeIn = ({ children, delay = 0, className = "" }: { children: React.ReactNode, delay?: number, className?: string }) => (
  <motion.div
    initial={{ opacity: 0, y: 15 }}
    whileInView={{ opacity: 1, y: 0 }}
    viewport={{ once: true, margin: "-50px" }}
    transition={{ duration: 0.8, delay, ease: [0.16, 1, 0.3, 1] }}
    className={className}
  >
    {children}
  </motion.div>
);

export default function App() {
  return (
    <>
      <div className="scanlines"></div>

      <nav className="fixed top-0 left-0 right-0 z-50 flex items-center justify-between px-8 h-[52px] bg-[rgba(10,12,9,0.95)] border-b border-dk-border backdrop-blur-sm">
        <div className="font-mono text-[13px] text-dk-green tracking-[0.15em]">DOOMSDAY_KIT // v1.0-alpha</div>
        <div className="hidden md:flex gap-8">
          <a href="#products" className="font-mono text-[11px] text-dk-text-dim no-underline tracking-[0.1em] uppercase transition-colors hover:text-dk-green">Products</a>
          <a href="#resources" className="font-mono text-[11px] text-dk-text-dim no-underline tracking-[0.1em] uppercase transition-colors hover:text-dk-green">Resources</a>
          <a href="#roadmap" className="font-mono text-[11px] text-dk-text-dim no-underline tracking-[0.1em] uppercase transition-colors hover:text-dk-green">Roadmap</a>
          <a href="#install" className="font-mono text-[11px] text-dk-text-dim no-underline tracking-[0.1em] uppercase transition-colors hover:text-dk-green">Install</a>
        </div>
        <div className="flex items-center gap-2 font-mono text-[11px] text-dk-text-dim">
          <div className="w-[7px] h-[7px] bg-dk-green rounded-full animate-pulse-ring"></div>
          SYSTEM NOMINAL
        </div>
      </nav>

      <Suspense fallback={null}>
        <div className="fixed inset-0 z-[-1] pointer-events-none opacity-40">
           <Hologram />
        </div>
      </Suspense>

      <section className="min-h-screen flex flex-col justify-center py-16 px-8 relative overflow-hidden">
        <div className="hero-grid"></div>
        <div className="absolute font-mono text-[10px] text-dk-text-dim tracking-[0.1em] top-[72px] left-8">LAT: 48.8566° N / LON: 2.3522° E<br/>SYS: OFFLINE-READY</div>
        <div className="absolute font-mono text-[10px] text-dk-text-dim tracking-[0.1em] top-[72px] right-8 text-right">BUILD: 2026.06.10<br/>STATUS: PRE-RELEASE</div>
        <div className="absolute font-mono text-[10px] text-dk-text-dim tracking-[0.1em] bottom-8 left-8">DOOMSDAY-KIT-MOBILE // DOOMSDAY-KIT-PC</div>
        <div className="absolute font-mono text-[10px] text-dk-text-dim tracking-[0.1em] bottom-8 right-8 text-right">OPEN SOURCE // MIT LICENSE</div>

        <div className="relative max-w-[900px] z-10 w-full mx-auto">
          <FadeIn>
            <div className="alert-bar mb-10">
              <span className="animate-blink">▌</span>
              CRITICAL INFRASTRUCTURE NOTICE — INTERNET BLACKOUT SCENARIO DETECTED
            </div>

            <h1 className="font-cond font-black text-[clamp(64px,12vw,140px)] leading-[0.92] tracking-[-0.02em] text-[#E8F0E0] uppercase mb-[0.4em]">
              DOOMSDAY<br/><span className="text-dk-green relative inline-block">KIT</span>
            </h1>
            <div className="font-cond font-semibold text-[clamp(18px,3vw,26px)] text-dk-text-dim tracking-[0.1em] uppercase mb-[2.5rem] border-l-[3px] border-dk-green pl-[14px]">Offline Survival Software Suite</div>
            <p className="text-[16px] leading-[1.65] text-dk-text-dim max-w-[560px] mb-[3rem]">
              Install it on a secondary device. Forget about it.<br/>
              It silently downloads <strong className="text-dk-text font-medium">Wikipedia, survival manuals, medical references, and a local AI</strong> — everything you need when the internet disappears.
            </p>

            <div className="flex items-center gap-4 flex-wrap">
              <a href="#install" className="btn-primary">Download now</a>
              <a href="https://github.com/anonyme-afk/DOOMSDAY-KIT" className="btn-ghost">View on GitHub</a>
            </div>

            <div className="flex gap-12 mt-16 pt-8 border-t border-dk-border flex-wrap">
              <div className="flex flex-col gap-1">
                <span className="font-mono text-[28px] text-dk-green font-normal">~15GB</span>
                <span className="font-mono text-[10px] text-dk-text-dim tracking-[0.12em] uppercase">Default payload</span>
              </div>
              <div className="flex flex-col gap-1">
                <span className="font-mono text-[28px] text-dk-green font-normal">150GB+</span>
                <span className="font-mono text-[10px] text-dk-text-dim tracking-[0.12em] uppercase">Optional content</span>
              </div>
              <div className="flex flex-col gap-1">
                <span className="font-mono text-[28px] text-dk-green font-normal">100%</span>
                <span className="font-mono text-[10px] text-dk-text-dim tracking-[0.12em] uppercase">Offline capable</span>
              </div>
              <div className="flex flex-col gap-1">
                <span className="font-mono text-[28px] text-dk-green font-normal">2</span>
                <span className="font-mono text-[10px] text-dk-text-dim tracking-[0.12em] uppercase">Platforms</span>
              </div>
            </div>
          </FadeIn>
        </div>
      </section>

      <div className="h-px bg-dk-border mx-8"></div>

      <section className="py-24 px-8 max-w-5xl mx-auto" id="products">
        <FadeIn>
          <div className="section-label">Products</div>
          <h2 className="font-cond font-black text-[clamp(36px,6vw,64px)] leading-none uppercase text-[#E8F0E0] mb-4">Two distinct<br/>deployments</h2>

          <div className="grid grid-cols-1 md:grid-cols-2 gap-[2px] mt-12 w-full">
            <div className="product-card mobile h-full flex flex-col">
              <div>
                <span className="product-tag bg-[rgba(76,175,80,0.1)] text-dk-green border-dk-green-dim block w-fit border font-mono text-[10px] tracking-[0.15em] uppercase px-[10px] py-[4px] mb-[1.5rem]">V1 — Priority</span>
                <div className="font-cond font-black text-[42px] uppercase text-[#E8F0E0] leading-none mb-[0.3em]">Mobile</div>
                <div className="font-mono text-[11px] text-dk-text-dim mb-[1.5rem]">Android + iOS // Flutter</div>
                <p className="text-[15px] leading-[1.6] text-dk-text-dim mb-[2rem]">Silent background app for your secondary phone. Auto-syncs every 24h over WiFi. Gemma 3 1B local AI, Kiwix ZIM reader, resumable downloads, offline maps.</p>
              </div>
              <div className="flex flex-wrap gap-[6px] mt-auto">
                {['Flutter', 'Dart', 'Gemma 3 1B', 'MediaPipe', 'Kiwix FFI', 'Riverpod', 'sqflite', 'Workmanager'].map(tag => (
                  <span key={tag} className="font-mono text-[10px] text-dk-text-dim bg-[rgba(255,255,255,0.03)] border border-dk-border px-[8px] py-[3px] tracking-[0.08em]">{tag}</span>
                ))}
              </div>
            </div>
            
            <div className="product-card pc h-full flex flex-col">
              <div>
                <span className="product-tag bg-[rgba(255,160,0,0.1)] text-dk-amber border-dk-amber-dim block w-fit border font-mono text-[10px] tracking-[0.15em] uppercase px-[10px] py-[4px] mb-[1.5rem]">V2 — Coming</span>
                <div className="font-cond font-black text-[42px] uppercase text-[#E8F0E0] leading-none mb-[0.3em]">PC</div>
                <div className="font-mono text-[11px] text-dk-text-dim mb-[1.5rem]">Windows / Linux / Mac // Docker</div>
                <p className="text-[15px] leading-[1.6] text-dk-text-dim mb-[2rem]">Full Docker stack with Ollama, Qdrant RAG, Kiwix Serve, offline tiles, and a Command Center dashboard at port 8080. One-command installer.</p>
              </div>
              <div className="flex flex-wrap gap-[6px] mt-auto">
                {['Docker', 'Ollama', 'Qdrant', 'Kiwix Serve', 'ProtoMaps', 'Kolibri', 'Syncthing', 'Node.js'].map(tag => (
                  <span key={tag} className="font-mono text-[10px] text-dk-text-dim bg-[rgba(255,255,255,0.03)] border border-dk-border px-[8px] py-[3px] tracking-[0.08em]">{tag}</span>
                ))}
              </div>
            </div>
          </div>
        </FadeIn>
      </section>

      <div className="h-px bg-dk-border mx-8"></div>

      <section className="py-24 px-8 max-w-5xl mx-auto" id="resources">
        <FadeIn>
          <div className="section-label">Default payload</div>
          <h2 className="font-cond font-black text-[clamp(36px,6vw,64px)] leading-none uppercase text-[#E8F0E0] mb-4">What gets<br/>downloaded</h2>

          <div className="grid grid-cols-1 sm:grid-cols-2 md:grid-cols-3 gap-[2px] mt-12 border border-dk-border bg-dk-border">
            {[
              { icon: '⬡', name: 'Local AI', size: '~1.2 GB', desc: 'Gemma 3 1B-IT INT4 via MediaPipe. Full chat, streaming, image input — 100% offline.' },
              { icon: '◈', name: 'Wikipedia', size: '~890 MB – 3 GB', desc: 'Simple English + Wikipedia for Schools. Full text search, no internet required.' },
              { icon: '✚', name: 'Medical Refs', size: '~175 MB', desc: 'MedlinePlus + "Where There Is No Doctor" guide. Emergency field medicine.' },
              { icon: '◉', name: 'Repair Guides', size: '~5 GB', desc: 'iFixit full archive. Fix anything from electronics to machinery without a connection.' },
              { icon: '◧', name: 'Survival Manuals', size: '~90 MB', desc: 'US Army FM 21-76, fire/water/shelter/plants/first aid bundle.' },
              { icon: '◌', name: 'Offline Maps', size: 'Region-variable', desc: 'OsmAnd / Organic Maps. User-selected region, full vector tiles.' },
            ].map((res, i) => (
              <div key={i} className="bg-dk-surface border border-dk-border p-6 h-full hover:bg-[rgba(255,255,255,0.01)] transition-colors">
                <div className="font-mono text-[22px] text-dk-green mb-4">{res.icon}</div>
                <div className="font-cond font-bold text-[16px] uppercase text-[#E8F0E0] mb-1">{res.name}</div>
                <div className="font-mono text-[11px] text-dk-amber">{res.size}</div>
                <p className="text-[13px] text-dk-text-dim mt-2 leading-[1.5]">{res.desc}</p>
              </div>
            ))}
          </div>
        </FadeIn>
      </section>

      <div className="h-px bg-dk-border mx-8"></div>

      <section className="py-24 px-8 max-w-3xl mx-auto w-full" id="roadmap">
        <FadeIn>
          <div className="section-label">Roadmap</div>
          <h2 className="font-cond font-black text-[clamp(36px,6vw,64px)] leading-none uppercase text-[#E8F0E0] mb-4">Build status</h2>

          <div className="flex flex-col mt-12">
            {[
              { time: 'Phase 1', class: 'done', title: 'Concept & Architecture', desc: 'Full concept defined. Resource lists finalized for both mobile and PC. Architecture split into two distinct products. Mega-prompt written.', badge: 'Complete', badgeClass: 'bg-[rgba(76,175,80,0.1)] text-dk-green border-dk-green-dim' },
              { time: 'Phase 2', class: 'current', title: 'Mobile — Code Generation', desc: 'pubspec.yaml → manifest.json → core services → screens. Flutter codebase generation in execution order via AI Studio.', badge: 'In progress', badgeClass: 'bg-[rgba(255,160,0,0.1)] text-dk-amber border-dk-amber-dim' },
              { time: 'Phase 3', class: '', title: 'Mobile — Alpha Release', desc: 'APK build, GitHub repo launch, F-Droid submission. Community feedback from r/preppers, r/selfhosted.', badge: 'Upcoming', badgeClass: 'bg-[rgba(255,255,255,0.03)] text-dk-text-dim border-dk-border' },
              { time: 'Phase 4', class: '', title: 'PC — Docker Stack', desc: 'docker-compose.yml, install.sh, install.ps1, Command Center dashboard. Ollama + Qdrant RAG integration.', badge: 'Upcoming', badgeClass: 'bg-[rgba(255,255,255,0.03)] text-dk-text-dim border-dk-border' },
            ].map((tl, i) => (
              <div key={i} className={`tl-item ${tl.class} grid grid-cols-[80px_1px_1fr] gap-[0_24px] min-h-[80px] group`}>
                <div className="font-mono text-[11px] text-dk-text-dim text-right pt-[2px] tracking-[0.08em]">{tl.time}</div>
                <div className="tl-line"><div className="tl-dot transition-all group-hover:scale-110"></div></div>
                <div className="pb-10 pt-0">
                  <div className="font-cond font-bold text-[18px] uppercase text-[#E8F0E0] mb-1">{tl.title}</div>
                  <div className="text-[13px] text-dk-text-dim leading-[1.5]">{tl.desc}</div>
                  <span className={`inline-block font-mono text-[9px] tracking-[0.1em] uppercase px-2 py-[2px] mt-2 border ${tl.badgeClass}`}>
                    {tl.badge}
                  </span>
                </div>
              </div>
            ))}
          </div>
        </FadeIn>
      </section>

      <div className="h-px bg-dk-border mx-8"></div>

      <section className="py-24 px-8 max-w-5xl mx-auto w-full" id="install">
        <FadeIn>
          <div className="section-label">Install</div>
          <h2 className="font-cond font-black text-[clamp(36px,6vw,64px)] leading-none uppercase text-[#E8F0E0] mb-4">Get started</h2>
          <p className="text-dk-text-dim text-[15px] leading-[1.6] max-w-[520px] mb-8">Mobile APK and PC Docker stack will be available at launch. Until then, watch the repo or join early testers.</p>

          <div className="bg-black border border-dk-border p-6 md:p-8 mt-12 font-mono text-[13px] leading-[1.8]">
            <div className="text-dk-text-dim"><span className="text-dk-green"># PC — one-command install (coming soon)</span></div>
            <div className="text-dk-text-dim"><span className="text-dk-green">$</span> curl -fsSL https://raw.githubusercontent.com/anonyme-afk/DOOMSDAY-KIT/main/install.sh | bash</div>
            <div className="text-dk-text-dim mt-3"><span className="text-dk-green"># Windows</span></div>
            <div className="text-dk-text-dim"><span className="text-dk-green">PS{'>'}</span> irm https://raw.githubusercontent.com/anonyme-afk/DOOMSDAY-KIT/main/install.ps1 | iex</div>
            <div className="text-dk-text-dim mt-3"><span className="text-dk-amber">[✓] Checking Docker installation...</span></div>
            <div className="text-dk-text-dim"><span className="text-dk-amber">[✓] Pulling services: ollama, qdrant, kiwix-serve, kolibri...</span></div>
            <div className="text-dk-text-dim"><span className="text-dk-amber">[↓] Downloading manifest.json...</span></div>
            <div className="text-dk-text-dim"><span className="text-dk-amber">[↓] Queuing default payload (~15 GB)...</span></div>
            <div className="text-dk-text-dim"><span className="text-dk-amber">[✓] Command Center available at http://localhost:8080</span></div>
            <div className="text-dk-text-dim mt-3"><span className="text-dk-green">ready</span><span className="inline-block w-[8px] h-[14px] bg-dk-green animate-blink align-middle ml-[2px]"></span></div>
          </div>

          <div className="flex gap-4 flex-wrap mt-8">
            <a href="https://github.com/anonyme-afk/DOOMSDAY-KIT" className="btn-primary">Star on GitHub</a>
            <a href="https://reddit.com/r/preppers" className="btn-ghost">Join r/preppers</a>
          </div>
        </FadeIn>
      </section>

      <footer className="py-12 px-8 border-t border-dk-border flex justify-between items-center flex-wrap gap-8">
        <div className="font-mono text-[12px] text-dk-text-dim">
          DOOMSDAY_KIT // Open Source // MIT License<br/>
          <span className="text-dk-text-dim text-[10px] opacity-70">Built by anonyme-afk</span>
        </div>
        <div className="flex gap-8">
          <a href="https://github.com/anonyme-afk/DOOMSDAY-KIT" className="font-mono text-[11px] text-dk-text-dim tracking-[0.08em] uppercase no-underline transition-colors hover:text-dk-green">GitHub</a>
          <a href="https://github.com/anonyme-afk/DOOMSDAY-KIT/tree/main/doomsday-mobile" className="font-mono text-[11px] text-dk-text-dim tracking-[0.08em] uppercase no-underline transition-colors hover:text-dk-green">Mobile</a>
          <a href="https://github.com/anonyme-afk/DOOMSDAY-KIT/tree/main/doomsday-pc" className="font-mono text-[11px] text-dk-text-dim tracking-[0.08em] uppercase no-underline transition-colors hover:text-dk-green">PC</a>
          <a href="https://github.com/anonyme-afk/DOOMSDAY-KIT/blob/main/README.md" className="font-mono text-[11px] text-dk-text-dim tracking-[0.08em] uppercase no-underline transition-colors hover:text-dk-green">Docs</a>
        </div>
      </footer>
    </>
  );
}
