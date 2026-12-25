# Portfolio project readiness review

Copy this into the private planning workspace at project kickoff. In a public Git checkout, resolve the local exclude file with `git rev-parse --git-path info/exclude`, add `/.t3/PROJECT_READINESS.md` to that file for an untracked record, and confirm `git check-ignore -- .t3/PROJECT_READINESS.md` succeeds before filling it. If the record is already tracked, keep private evidence in a separate ignored file and publish only a sanitized summary. For every check record Pass, Fail, Unknown or Not applicable, the reason, owner and a reproducible command or evidence link. Record the tested commit and platform. Keep critical failures visible even when other checks pass.

## Before implementation

- Name the user, the painful task and one measurable success condition. Define the smallest runnable demonstration and the failure that should stop a release.
- Choose the delivery target (library, local tool, shared service). Record the trust boundary, data lifetime, secrets, cost cap and recovery plan. Explain why optional infrastructure is included or deferred.
- Write one successful example, one negative control and one missing-evidence case. Define the independent source of truth. For AI tasks separate deterministic fixtures from real model trials, with model, prompt, budget and repeated-run plan.
- List every shipped interface and its automated check. Plan a clean install and first-use command before coding.
- Screen the orchestrator skill's `references/project-optimization.md` catalog for applicable improvements. Record decisions here or link the PRD section that owns them. Revisit affected decisions when scope or risk changes, at the first working slice, and before release.

## Optimization decisions

Record only material choices individually; group exclusions by section with a reason. For each candidate, record the baseline and target, feasible alternatives, decision and rationale, cost and operational tradeoffs, and evidence or verification plan. Keep evidence tied to the revision and environment. For a deferral, record its owner and revisit trigger. Link the review for material risks.

| Area or candidate | Decision and reason | Baseline, target, and alternatives | Verification status and evidence | Owner and next action |
| --- | --- | --- | --- | --- |
| | | | | |

## First working slice and every pull request

- CI starts on a clean machine. Check formatting, types, unit and integration tests, production build and installed artifact. Include frontend, optional plugins and API contracts where shipped.
- Prove a deliberate defect fails the right check. Test unavailable dependencies, retries, privacy boundaries and malformed inputs. Use synthetic data without paid credentials in public CI.
- For a service, test startup, health, shutdown and recovery in the intended environment. For local software, test clean install, restart, offline use and data export. Only require container or cloud checks if supported.
- Review dependencies, secret handling, least privilege and security reports. Keep test logs and evidence tied to the commit.

## Before publication

- From an exported checkout, follow the README verbatim. Have a second person explain the failure and reproduce the fix. Check links, screenshots and mobile readability.
- Inspect public files and history for sensitive data. Decide licensing and document support, contributions, issue reporting and security disclosure.
- Publish exact test scope, skipped checks, limitations and an example report. Distinguish measured results from proposed features.
- Verify hosted checks on the published SHA. Reconcile external scores against source evidence. Track unsupported claims as unknown.

## Decision record

Project / owner / delivery target / revision / date:

| Check | Required for this target? | Status | Evidence or reason | Owner and next action |
| --- | --- | --- | --- | --- |
| User outcome and negative control | Yes | Unknown | | |
| Clean install and first use | Yes | Unknown | | |
| CI for each shipped interface | Yes | Unknown | | |
| Trust boundaries and private data | Yes | Unknown | | |
| AI evaluation and failure recovery | Decide | Unknown | | |
| Packaging, deployment and rollback | Decide | Unknown | | |
| Accessibility and UI smoke | Decide | Unknown | | |
| Publication, license and support | Decide | Unknown | | |

Split rows by interface where needed. Record local and hosted evidence separately. A required Fail or Unknown blocks a readiness claim. N/A requires a reason. Never infer a pass from a badge, planned workflow or a third-party score. Track a specific next action in the handoff.

## Optional internal comparison

For comparable projects use architecture 15, functionality 15, testing 15, security 10, delivery 10, AI evaluation 15, UX 5, documentation 10 and repository maturity 5. Define checks before implementation. Score each category by its fraction of applicable checks with verified passes. Count unknown checks as unverified, exclude justified N/A and normalize over applicable weights. Report evidence coverage, unknowns and blockers alongside the score. This is an internal heuristic, never an official rating or an override for a failed gate.
