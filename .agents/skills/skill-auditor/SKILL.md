---
name: skill-auditor
description: Evaluates external skills.sh packages, GitHub skill repos, and local skill libraries for token bloat, overlap, and real-world utility.
---

# Skill Auditor & Anti-Bloat Gate

Evaluate any candidate skill (from `skills.sh`, GitHub, or a local folder) **before** installing it so the agent never loses reasoning quality to context bloat or conflicting instructions.

## 5-Metric Evaluation Rubric

1. **Token Weight (L1 / L2 / L3 Check):**
   - Measure YAML frontmatter (`name` + `description`): target **<200 bytes** (~50 tokens) always-on. Flag >400 bytes.
   - Measure `SKILL.md` body: target **<10 KB** (~2,500 tokens). Flag >20 KB unless heavy data is isolated in `references/` or `scripts/`.
   - Inspect `references/` and `scripts/`: confirm heavy assets are lazy-loaded (Level 3), not stuffed into `SKILL.md`.
2. **Signal-to-Noise Ratio:**
   - Does it enforce concrete workflows, deterministic scripts, checkable invariants, or curated domain data?
   - Or is it vague motivational prose the base model already knows?
3. **Overlap & Conflict Check:**
   - Compare against already-installed skills (especially in Design, Workflow/Planning, and Code Review).
   - Never install two opinionated workflow orchestrators (e.g., `superpowers` + `orchestrator-master`) or multiple competing UI taste packs at once.
4. **Real-World Proof & Maintenance:**
   - Check `skills.sh` adoption, GitHub stars/issues, recent maintenance, and whether third-party blind reviews verify measurable gains.
5. **Security & Supply-Chain Sanity:**
   - Inspect `scripts/*` and shell instructions before running anything. Flag unpinned `curl | sh`, opaque binaries, or prompt-injection risks in untrusted skills.

## Verdict Categories
Assign every audited skill **one** clear verdict:
- **`CORE`** — High ROI, lean, zero overlap; install by default.
- **`CONDITIONAL`** — Strong for specific stacks/tasks (e.g., mobile, React, codebase graph); install only when the project needs it.
- **`EXTENSION_PACK`** — Specialized domain (3D/Sculta, Video/Diagrams, AppSec/RE); keep in `packs/` at 0 tokens until activated.
- **`CONCEPT_ONLY`** — Great philosophy, but installing the bundle causes bloat/conflict; extract core rules into `AGENTS.md` and do not install wholesale.
- **`DROP`** — Redundant, bloated, stale, or lower quality than an existing pick.

Write audit entries using: `[Skill | Source | Size/Load | Overlap | Verdict | Rationale]`.
