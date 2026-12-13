# Smart Risk-Based Git, Worktree & PR Safety Policy

Protect working code without drowning greenfield prototyping in unnecessary Git ceremony.

## 1. Risk-Based Decision Matrix

| Scenario | Recommended Action | Why |
| :--- | :--- | :--- |
| **New version / major redesign (`v2` of UI, API rewrite)** | **Strongly recommend** branch `v2/<slug>` (or isolated worktree) + Draft PR | Keeps working `main` safe; lets user compare before/after cleanly and merge only when happy |
| **Experimental or competing alternative approach** | **Recommend** branch `exp/<slug>` + Draft PR (or parallel worktree) | Zero risk to baseline; easy to discard or merge |
| **Feature work on an existing codebase** | Branch `feat/<slug>` + PR after `T3` read-only review passes | Clean history, atomic rollback, automated CI checks |
| **Parallel multi-agent execution (2+ coding workers)** | Dedicated `isolation: "worktree"` per worker -> integrate -> review -> PR | Eliminates merge conflicts and cross-agent file stomping |
| **Greenfield v0 initial scaffold or tiny single-file fix** | Direct work on `main` (or initial feature branch if user prefers) | Avoids PR friction before a working baseline exists |

---

## 2. Proactive Orchestrator Phrasing
Whenever the user asks to try a different version, redesign a working feature, or make a high-blast-radius change on an existing repo, pause and recommend:

> "Since we already have a working baseline, I recommend creating a separate branch (`v2/<topic>`) and opening a Pull Request for this experiment so `main` stays safe and you can review the diff before merging. Should I spin up a branch/worktree for this?"

---

## 3. No-Remote Local Fallback
If `git remote -v` is empty (local-only Git repo):
1. Still create a dedicated local branch (`git checkout -b v2/<slug>` or worktree) for risky/v2 work.
2. Run full verification + `T3` read-only diff review (`git diff main...HEAD`).
3. Present a concise change summary and ask the user before merging back into `main` (`git merge --no-ff`).
4. Never fabricate or force-push to a remote without explicit user instruction.

---

## 4. Clean PR Hygiene
- Summarize **What Changed**, **Contracts/Migrations**, **Verification Commands + Outputs**, and **`T3` Review Status** in the PR description.
- Never commit `.env*`, secrets, build outputs, or private local audits (`.t3/local-audit/`).
