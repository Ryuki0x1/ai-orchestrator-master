# Extension Pack: Authorized AppSec, RE & Build Hardening (`appsec-re`)

- **Default State:** Opt-in (`0` always-on tokens until enabled in `.t3/ORCHESTRATOR_CONFIG.md`).
- **Best For:** Authorized web/cloud penetration testing, defensive reverse-engineering audits on your own binaries/bundles, and hardening release builds against automated AI reverse engineering.

---

## 1. Curated Tooling Matrix

| Capability | Skill / Tool | Source | Use Case |
| :--- | :--- | :--- | :--- |
| **Authorized Vulnerability Discovery & Attack Matrices** | `Claude-BugHunter` | `elementalsouls/Claude-BugHunter` | Structured pentesting & bug-bounty workflows across web apps and cloud IAM |
| **Reverse Engineering Analysis (Ghidra / Hopper / Traffic)** | `REA` (`morluto/rea`) | `morluto/rea` | Inspecting compiled binaries, Electron ASAR, or web traffic to separate observed behavior from assumptions |
| **Closed-Loop Anti-RE Build Hardening** | `BLA` (`qybaihe/bla`) | `qybaihe/bla` | Audits exposed source maps, applies format-specific hardening to `dist/`/`build/` (JS/TS, Electron, WASM, Python, Android DEX), and verifies runtime equivalence |

---

## 2. Mandatory Authorization & Safety Guardrails
1. **Strict Scope Lock:** Only run `Claude-BugHunter` or `REA` against **systems, binaries, and domains you own or hold explicit written authorization to test**. Never probe unauthorized external targets.
2. **Non-Destructive Build Hardening (`BLA`):** Always target build artifacts (`dist/`, `build/`, `out/`) via staging directories first—never mutate raw source code—and run the full runtime equivalence test suite after hardening.
3. **Model Routing:** Run security analysis and hardening verification on **`T2`/`T3`** (`gpt-6.2-sol`, `gpt-6.1-terra`, `claude-opus-5-5`)—never downgrade security gates to weak `T1` models.
