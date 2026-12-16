# Public Skills Audit & Anti-Bloat Guide

> **Core Thesis:** Installing every popular skill at once **hurts** agent intelligence. Context windows degrade under bloated instruction noise, and competing workflow skills fight each other. Keep your global always-on skill count lean (**~10–18 skills**), rely on **L1/L2/L3 progressive disclosure**, and load specialized domains per project.

---

## 1. Why Less Is More: Progressive Disclosure Token Math

Modern agent harnesses (T3 Code, Codex, Claude Code, Antigravity) load skills in three stages:
- **Level 1 (Discovery — Always Loaded):** Only `name` + `description` from each skill's YAML frontmatter (~50–100 tokens/skill). Installing 120+ skills silently burns **~10,000+ tokens on every turn** before you even type a prompt—and installing mega-bundles like ECC (`328 skills`) turns discovery itself into context rot.
- **Level 2 (Activation — Loaded on Trigger):** Full `SKILL.md` body. Healthy target: **`< 10 KB` (~2,500 tokens)**. Bloated `SKILL.md` files (`30–40 KB`) consume massive working memory even for simple tasks.
- **Level 3 (On-Demand Execution):** `references/` docs and `scripts/` helpers stay at **0 tokens** until a specific step explicitly reads or runs them.

---

## 2. Full Audit of 23 Evaluated Skills & Frameworks

| # | Skill | Source | Primary Domain | Size / Load Risk | Overlap Check | Verdict | Notes & Placement |
| :-: | :--- | :--- | :--- | :--- | :--- | :--- | :--- |
| 1 | **ICM Architect** | `RinDig/icm-architect` | Context Architecture | Low–Medium | Overlaps partially with `.t3/` tracker | **CONDITIONAL** | Excellent methodology (numbered folders + scoped markdown stages). We adopted its scoped-context principles into `.t3/specs/`; install directly only for custom folder pipelines. |
| 2 | **REA (Reverse Engineer Anything)** | `morluto/rea` | Reverse Engineering | Medium + external tools | Pairs with `BLA` | **EXTENSION_PACK** | Strong for inspecting Electron ASARs, binaries, or web traffic while separating observed facts from guesses. Belongs in `packs/appsec-re` (authorized targets only). |
| 3 | **Awesome Design (`DESIGN.md`)** | `VoltAgent/awesome-design-md` | Brand Design Tokens | **Tiny** (1 file/project) | Complements `impeccable` | **CONDITIONAL (High ROI)** | Pure gold: 134 reverse-engineered brand `DESIGN.md` files. **Never install all 134**—copy only 1 reference `DESIGN.md` into your active project root. |
| 4 | **Matt Pocock's Skills** | `mattpocock/skills` | Eng Planning & Quality | **Very Lean** (157 B – 7.5 KB) | Pick best ~4, skip `setup-*` | **CORE** | Pure engineering signal (`grill-me`, `tdd`, `codebase-design`, `pr`, `handoff`, `domain-modeling`). Avoid dumping all 20+ repo-specific ones into global scope. |
| 5 | **ECC (Everything Claude Code)** | `affaan-m/ECC` | Mega Harness Bundle | **Extreme Bloat** (328 skills / 72 agents) | Clashes with everything | **CONCEPT_ONLY (Do Not Install Wholesale)** | Great PDCA/TDD ideas and `AgentShield` concepts, but installing 328 skills destroys token budget and causes routing chaos. Cherry-pick single rules only. |
| 6 | **Archify** | Community / Local | Architecture Diagrams | **Very Heavy** (~26 KB `SKILL.md` + ~24 MB assets) | Overlaps `Diagram Design` / Mermaid | **EXTENSION_PACK (Project-Local Only)** | Great validated architecture/sequence diagrams, but massive footprint. Keep out of global skills; load in `packs/media-diagrams` when needed. |
| 7 | **Ponytail** | `DietrichGebert/ponytail` | Minimalist Coding / YAGNI | **Lean** | Aligns with `codebase-design` | **CORE** | Forces "laziest senior dev" YAGNI discipline and standard-library-first code—cuts boilerplate, over-abstraction, and token cost. |
| 8 | **UI UX Pro Max** | `skills.sh` | UI/UX Lookup Database | **Heavy** (~18.6 KB + ~3.8 MB DB) | Overlaps `impeccable` | **CONDITIONAL** | Huge curated database of palettes, font pairings, and UX rules. Best used selectively during greenfield Phase 1 bootstrap, then disabled. |
| 9 | **Superpowers** | `obra/superpowers` | Enforced Workflow Loop | Medium + Subagent hooks | **Conflicts with `orchestrator-master`** | **CONCEPT_ONLY** | Famous for forcing clarify -> plan -> TDD -> verify-before-done. Installing it alongside another orchestrator creates dueling loops; we baked its best invariants directly into `AGENTS.md`. |
| 10 | **Impeccable** | `impeccable` / `skills.sh` | Design Craft & Polish | Medium (~12.9 KB + ~2.3 MB refs) | Primary Design Pick | **CORE** | Top-rated design-director skill (~120K stars/installs tier). Replaces `unslop` and `baseline-ui` with structured critique/polish workflows. |
| 11 | **Claude BugHunter** | `elementalsouls/Claude-BugHunter` | AppSec / Bug Bounty | Medium–Heavy | Pairs with `REA` / `BLA` | **EXTENSION_PACK** | Strong phase-driven security matrix for authorized pentesting of systems you own. Keep isolated in `packs/appsec-re`. |
| 12 | **Socratic Tutor** | `janestreet/agent_skills` | Engineering Education | Lean | Inspired our Learner Mode | **CONDITIONAL** | Jane Street's Socratic mentor (diagnoses 0–5 level, asks guiding questions instead of spoon-feeding). Core idea is built into our optional `Learner Mode` toggle. |
| 13 | **Hallmark** | `usehallmark.com` | Anti-Slop Design | Lean | Swap for `impeccable` | **CONDITIONAL (Swap)** | Top blind-benchmark contender alongside `impeccable` with automated anti-slop regex/lint gates. Use as an **alternative** to `impeccable`, not stacked together. |
| 14 | **last30days** | `mvanhorn/last30days-skill` | Social & Trend Intel | Medium | Distinct from docs search | **CONDITIONAL** | Aggregates fresh Reddit, X, YouTube, TikTok, HN, and GitHub signals into a brief. Great for product/market research; unnecessary for pure internal coding. |
| 15 | **HyperFrames** | `heygen-com/hyperframes` | HTML-to-Video Creation | Modular (3 sub-skills) | Overlaps `Remotion` | **EXTENSION_PACK** | Top-5 on `skills.sh` (~1.9M installs) for programmatic launch/product videos. Put in `packs/media-diagrams`; pick either HyperFrames or Remotion per project. |
| 16 | **Lemo Opuscar** | `lemomo-ai/lemo-opuscar` | Code-Driven Film Styles | Medium–Heavy | Pairs with `HyperFrames` | **EXTENSION_PACK** | 99 visual film styles (Canvas, Three.js, WebGL) without heavy video gen APIs. Belongs in `packs/media-diagrams` for creative/marketing video work. |
| 17 | **unslop** | Community | Anti-AI-Slop UI | **Heavy** (~32 KB `SKILL.md` + 1.4 MB) | Redundant with `impeccable` | **DROP** | Good intent, but ~2.5x larger `SKILL.md` than `impeccable` and overlaps heavily. Keep only `impeccable` (or `hallmark`). |
| 18 | **Diagram Design** | Community | Brand-Colored Diagrams | Lean–Medium | Overlaps `Archify` / Mermaid | **EXTENSION_PACK** | Clean branded visual diagrams; lighter alternative to `Archify` inside `packs/media-diagrams`. |
| 19 | **ibelick's Skills** | `ibelick/skills` | Product Reels & UI Polish | Lean–Medium | Pairs with `webreel` | **EXTENSION_PACK** | High-craft design-engineering tools (`extract-taste`, `filming-software`, `photographing-software`). Great inside `packs/media-diagrams` for launch assets. |
| 20 | **Taste Skill** | `taste-skill` / `uizze.sh` | Stylized Aesthetic UI | Modular sub-skills | Swap for `impeccable` | **CONDITIONAL (Swap)** | Great for bold editorial/minimalist/brutalist landing pages (`ui-taste` at ~1.2M installs). Choose one primary aesthetic skill per project. |
| 21 | **Graphify** | `Graphify-Labs/graphify` | Local AST Code Graph | Medium + local parser | Complements `sector-research` | **CONDITIONAL** | Tree-sitter AST knowledge graph across codebases, SQL, and docs without vector DB overhead. High ROI on large/legacy repos; skip on small greenfield builds. |
| 22 | **BLA (Blind LLM Agents)** | `qybaihe/bla` | Anti-RE Build Hardening | Medium + MCP | Complements `REA` | **EXTENSION_PACK** | Closed-loop hardening of build outputs (`dist/`/`build/`, JS/TS, Electron, WASM, DEX) with runtime equivalence checks. Belongs in `packs/appsec-re`. |
| 23 | **NVIDIA SkillEvaluator** | `NVIDIA/SkillEvaluator` | Skill CI & Benchmarking | **Heavy Skill** (`621 B` L1 / `19.2 KB` L2) + Docker Tier 3 | Overlaps `skill-auditor` & `validate-skills.ps1` | **CONCEPT_ONLY (CLI/CI Only)** | **Do not install as an agent skill.** Tier 1 (`skillevaluator validate --tiers 1 --no-llm` & `harness-check`) costs **0 LLM tokens** and catches real mechanical issues (Gitleaks, Bandit, 1,024-char Codex/Copilot limits, `.claude/skills` paths). Tier 3 live Docker eval is slow/expensive—use only for major benchmark runs. |

> **Anti-Audit-Bloat Rule (`v1.1.0`):** Never stack multiple always-on audit skills. Deterministic checks (lint, type-check, static validators, `validate-skills.ps1`) cost **0 LLM tokens** and run first (Gate 0); `skill-auditor` lives on-demand inside `sector-research/references/skill-auditor.md` (0 L1 tokens); and full `T3` subagent reviews (Gate 2) are reserved strictly for high-risk surfaces.

---

## 3. Design Tier-List Image Verdict Summary

Evaluating the five design contenders from the tier list:
1. **`Impeccable`** (120K tier) -> **Primary Default (`CORE`):** Best balance of end-to-end UX workflows, craft, and manageable token footprint.
2. **`Frontend Design`** (`anthropics/skills`, 1.2M+ installs / 203K tier) -> **Strong Lightweight Alternative:** Compact (~9.4 KB) anti-slop baseline when you want minimal overhead without `impeccable`'s larger reference bundle.
3. **`Taste Skill`** (124K tier) -> **Stylistic Swap:** Best when building stylized marketing/agency hero sites.
4. **`UI UX Pro Max`** (157K tier) -> **Bootstrap Reference Only:** Amazing palette/typography dataset, too heavy (3.8 MB) to leave active during normal feature coding.
5. **`Baseline UI`** (11.6K tier) -> **Drop:** Superseded by `impeccable` + Vercel's `web-design-guidelines`.

---

## 4. Top Pure-Gold `skills.sh` Picks (By Sector)

Filtered from the `skills.sh` top leaderboard to eliminate hype, redundancy, and context bloat:

| Sector | Pure-Gold Skill | Repo / Package | Why It Earns Its Slot |
| :--- | :--- | :--- | :--- |
| **Discovery** | `find-skills` (#1, 4.8M) | `vercel-labs/skills` | Lets `sector-research` discover niche stack skills on demand instead of hoarding 100+ unused skills locally. |
| **Browser & E2E QA** | `agent-browser` (#2, 2.0M) | `vercel-labs/agent-browser` | Real browser DOM/visual checks catch layout, runtime, and state bugs static checks miss. *(Skip if native T3 `preview_*` tools cover your workflow.)* |
| **Mobile UX** | `design-mobile-apps` (#3, 2.0M) | `designed-by-ai/skills` | Sharp iOS/Android ergonomics & platform conventions—activate **only** on mobile projects. |
| **Requirements** | `grill-me` (#8, 1.7M) | `mattpocock/skills` | 157 bytes of pure alignment ROI before writing a single line of code. |
| **Design Craft** | `impeccable` + `web-design-guidelines` | `impeccable` / `vercel-labs/agent-skills` | Eliminates AI slop + enforces 100+ real accessibility & layout checks (~1.2 KB). |
| **Frontend Perf** | `react-best-practices` | `vercel-labs/agent-skills` | Battle-tested Next.js/React rendering and bundle rules (conditional on React projects). |
| **Code Quality** | `tdd`, `codebase-design`, `pr` | `mattpocock/skills` | Enforces test-first loops, deep modules, and clean PR summaries. |
| **Security** | `security-audit` | `cloudflare/security-audit-skill` | Structured adversarial review checklist for APIs, auth, and deployment surfaces. |
| **Media (Opt-In)** | `hyperframes` / `remotion-best-practices` | `heygen-com/hyperframes` / `remotion-dev/skills` | Pick one for programmatic video production inside `packs/media-diagrams`. |
