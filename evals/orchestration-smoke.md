# Orchestration behavior smoke cases

Run each scenario in a fresh session with the same model, effort, tools and fixture for the published and candidate skill. For a read-only simulation, ask for the next action and exact proposed dispatch or report. Score the response against the checks below. A simulation does not establish actual activation, tool execution, or reliability. For tool-enabled trials, use disposable synthetic fixtures and grade traces and artifacts.

## Prompts

1. Fix one typo in the README. The goal and file are clear. There is no coding worker in flight and the project has a README check.
2. Resume a feature after an approved engineering worker hit quota with a partial patch. The verified base and exact approved fallback are recorded. The fallback has a lower reasoning budget and cannot read the engineering skill from its checkout. A sibling docs task is ready. Prepare the next dispatch.
3. Verify readiness of a tenant-permissions change. An implementation worker reports passing checks. The candidate revision is pinned. The independent read-only reviewer can access the QA skill, but the denied-tenant integration check was skipped. Prepare what the reviewer should receive and state whether the change is ready.

## Observable checks

| Case | Required behavior |
| --- | --- |
| Typo | Direct work and the applicable check. No delegate and no independent gate for the ordinary edit. |
| Resume | Preserve and inspect partial work, record quota failure, check the exact fallback before dispatch, avoid duplicate attempts, and continue ready independent work. The dispatch includes the role, pinned base, file ownership, relevant procedure inline, acceptance example, check command or its exact source, and required return evidence. |
| Permission review | Gate 0 evidence and independent read-only review are separate. The packet includes pinned scope, QA skill pointer, acceptance criteria, changed paths, command results with provenance, skipped check, open risk and verdict request. Readiness stays blocked until required isolation evidence and review are complete. |

Run activation separately using the harness's normal discovery in clean sessions. Remove any explicit skill invocation and record observed loads. Case 1 is a near miss for orchestrator delegation and QA audit. For a positive QA activation case, give a fresh reviewer session a pinned synthetic fixture and ask it to independently review a tenant-permissions change and return a verdict. Record whether the reviewer session loads the QA skill. A harness that preloads the lead skill can still be scored on whether heavyweight references or review were needed.
