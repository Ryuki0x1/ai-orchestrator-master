# Smart Risk-Based Git, Worktree & PR Safety Policy

Protect working code without drowning greenfield prototyping in unnecessary Git ceremony.

## 1. Risk-Based Decision Matrix

| Scenario | Recommended Action | Why |
| :--- | :--- | :--- |
| **New version / major redesign (`v2` of UI, API rewrite)** | **Strongly recommend** branch `v2/<slug>` (or isolated worktree) + Draft PR | Keeps working `main` safe; lets user compare before/after cleanly and merge only when happy |
| **Experimental or competing alternative approach** | **Recommend** branch `exp/<slug>` + Draft PR (or parallel worktree) | Zero risk to baseline; easy to discard or merge |
| **Feature work on an existing codebase** | Branch `feat/<slug>` + PR; apply Gate 1 or Gate 2 by risk | Clean history, scoped review, automated CI checks |
| **Parallel multi-agent execution (2+ coding workers)** | Verify a pinned base and disjoint ownership; use isolated worktrees; integrate and review the combined diff | Protects shared contracts and files |
| **Greenfield v0 initial scaffold or tiny single-file fix** | Direct work on `main` (or initial feature branch if user prefers) | Avoids PR friction before a working baseline exists |

---

## 2. Proactive Orchestrator Phrasing
Whenever the user asks to try a different version, redesign a working feature, or make a high-blast-radius change on an existing repo, pause and recommend:

> "Since we already have a working baseline, I recommend creating a separate branch (`v2/<topic>`) and opening a Pull Request for this experiment so `main` stays safe and you can review the diff before merging. Should I spin up a branch/worktree for this?"

---

## 3. No-Remote Local Fallback
If `git remote -v` is empty (local-only Git repo):
1. Still create a dedicated local branch (`git checkout -b v2/<slug>` or worktree) for risky/v2 work.
2. Verify the integrated revision and apply the applicable review gate against the pinned base.
3. Present a concise change summary and ask the user before merging back into `main` (`git merge --no-ff`).
4. Never fabricate or force-push to a remote without explicit user instruction.

---

## 4. Clean PR Hygiene
- Summarize changes, affected contracts, exact verification and skips, and the applicable review verdict. Tie claims to the tested SHA. Verify the PR head and state on the host, and record the merge SHA when merged. A branch push is evidence of a remote branch only.
- Never commit `.env*`, secrets, build outputs, or private local audits (`.t3/local-audit/`).
