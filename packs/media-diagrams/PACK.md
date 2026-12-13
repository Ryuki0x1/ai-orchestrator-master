# Extension Pack: Product Films, Motion & Diagrams (`media-diagrams`)

- **Default State:** Opt-in (`0` always-on tokens until enabled in `.t3/ORCHESTRATOR_CONFIG.md`).
- **Best For:** Launch videos, interactive HTML-to-video motion graphics, software demo reels, cinema-style WebGL explainers, and branded architecture diagrams.

---

## 1. Curated Tooling Matrix

| Deliverable | Curated Skill / Tool | Source | Token / Asset Note |
| :--- | :--- | :--- | :--- |
| **Programmatic HTML-to-Video Launch / Promo Videos** | `hyperframes` / `hyperframes-cli` | `heygen-com/hyperframes` | Modular; install only when producing video timelines |
| **React-Driven Video Compositions** | `remotion-best-practices` | `remotion-dev/skills` | Lean ruleset for Remotion timelines & rendering |
| **High-Craft Product Demo Reels & Mockups** | `filming-software`, `photographing-software`, `extract-taste` | `ibelick/skills` | Focused design-engineering presentation helpers |
| **Scripted Browser Demo Recordings (MP4 / GIF)** | `webreel` (or `ui-demo`) | Installed / `skills.sh` | Automated Playwright/browser capture |
| **Code-Driven Cinematic Style Library (99 Film Styles)** | `lemo-opuscar` | `lemomo-ai/lemo-opuscar` | Canvas / Three.js / WebGL cinematic directors |
| **Validated Architecture & Flow Diagrams** | `archify` or `diagram-design` | Local / `skills.sh` | **Warning:** `archify` ships ~24 MB of assets; install project-local only when needed |

---

## 2. Routing & Anti-Bloat Rules
- **Pick ONE Video Engine per Project:** Choose **either** `HyperFrames` (HTML/CSS timeline), **or** `Remotion` (React timeline), **or** `webreel` (scripted real-app screen capture)—do not install all three simultaneously.
- **Diagrams:** Prefer built-in Mermaid inside `.md` specs for engineering docs; activate `archify` or `diagram-design` only when generating client-facing interactive visuals or custom brand diagrams.
- **Verification Gate:** Inspect rendered frames/MP4 output and verify audio/frame sync, resolution, and aspect ratio before completion.
