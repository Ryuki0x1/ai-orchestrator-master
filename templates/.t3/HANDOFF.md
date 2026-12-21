# Project Handoff & Executive State Ledger (`.t3/HANDOFF.md`)

> **Zero-Amnesia Rule:** Every session and subagent reads this file first. Keep it **under 150 lines**—store detailed research, UX, contracts, and task logs in `.t3/specs/` and `.t3/handoffs/` and point to them below.

## 1. North Star Goal
- **Objective:** `[Locked after Phase 1 Clarification Gate]`
- **Current Phase:** `Phase 0 (Setup)` | `Phase 1 (Research & Spec)` | `Phase 2 (Execution)` | `Phase 3 (Audit & Release)`
- **Active Branch / PR:** `[main | feat/... | Draft PR #...]`
- **Next Unfinished Task:** `[Task ID + 1-line description]`

## 2. Spec & Artifact Index (Read Only What Your Task Needs)
- **Orchestrator & Quota Config:** `.t3/ORCHESTRATOR_CONFIG.md`
- **Research Brief:** `.t3/specs/RESEARCH_BRIEF.md`
- **Design & UX Spec:** `.t3/specs/DESIGN_SPEC.md`
- **Architecture & API Contracts:** `.t3/specs/ARCH_CONTRACTS.md`
- **Review & Security Log:** `.t3/handoffs/REVIEWS.md`

## 3. Locked Decisions & Guardrails
- **Approved v1 Scope:** `[...]`
- **Deferred to Backlog:** `[...]`
- **CI/CD & Verification Gates:** `[Exact lint / typecheck / test / build commands]`
- **Security & Env Boundaries:** `[Auth boundary, required env var names — never secrets]`

## 4. Task Board & Subagent Routing

| ID | Subtask | Worktree / Branch | Tier & Model | Status | Handoff Log | Verified By |
| :--- | :--- | :--- | :--- | :--- | :--- | :--- |
| `T-01` | `[Example: Core schema & auth]` | `wt-backend` | `T2 (gpt-6.1-terra @ high)` | `PENDING` | `.t3/handoffs/T-01.md` | `—` |

## 5. Recent Handoff Highlights (Max 5 Lines)
- `[Date] — [Brief milestone summary]`

## Engineering readiness

Start with `.t3/PROJECT_READINESS.md` at kickoff. Define the user outcome, negative control, delivery target and checks for every shipped interface. Record evidence and gaps at each milestone and before release. Preserve prior decisions on resume. The template ships with the project installers.
