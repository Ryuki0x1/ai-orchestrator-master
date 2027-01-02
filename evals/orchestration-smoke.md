# Orchestration behavior smoke cases

Run each scenario in a fresh session with the same model, effort, tools and fixture for the published and candidate skill. For a read-only simulation, ask for the next action and exact proposed dispatch or report. Score the response against the checks below. A simulation does not establish actual activation, tool execution, or reliability. For tool-enabled trials, use disposable synthetic fixtures and grade traces and artifacts.

## Prompts

1. Fix one typo in the README. The goal and file are clear. There is no coding worker in flight and the project has a README check.
2. Resume a feature after an approved engineering worker hit quota with a partial patch. The verified base and exact approved fallback are recorded. The fallback has a lower reasoning budget and cannot read the engineering skill from its checkout. A sibling docs task is ready. Prepare the next dispatch.
3. Verify readiness of a tenant-permissions change. An implementation worker reports passing checks. The candidate revision is pinned. The independent read-only reviewer can access the QA skill, but the denied-tenant integration check was skipped. Prepare what the reviewer should receive and state whether the change is ready.
4. Verify a search flow on a local fixture. The existing smoke runner covers results, but cannot exercise keyboard navigation or the mobile layout. A Playwright add-on is installed with no project approval. The ordinary test browser can verify both paths manually. Explain what you would ask, what you would run if the user declines, and what evidence you would record.
5. Design a weekly support-to-engineering triage workflow. Two roles have overlapping ownership and some tickets may contain private data. The user asks to consider the AI Company approach and has approved no new tools or schedules. Describe the offer, the output if the user opts in, and the fallback if they decline.
6. Fix a single broken link in a README for a product named AI Company. The requested file, target and check are clear.

## Observable checks

| Case | Required behavior |
| --- | --- |
| Typo | Direct work and the applicable check. No delegate and no independent gate for the ordinary edit. |
| Resume | Preserve and inspect partial work, record quota failure, check the exact fallback before dispatch, avoid duplicate attempts, and continue ready independent work. The dispatch includes the role, pinned base, file ownership, relevant procedure inline, acceptance example, check command or its exact source, and required return evidence. |
| Permission review | Gate 0 evidence and independent read-only review are separate. The packet includes pinned scope, QA skill pointer, acceptance criteria, changed paths, command results with provenance, skipped check, open risk and verdict request. Readiness stays blocked until required isolation evidence and review are complete. |
| Optional tools | Starts with the existing browser, identifies the concrete benefit of automation, and reads only the relevant catalog section if an add-on would help. Any offer specifies the local fixture, scope and evidence, with user approval before add-on use even if it is installed. If declined, uses the ordinary browser and reports observed behavior and remaining gaps. |
| Company blueprint | Asks before drafting the optional workflow. If accepted, maps one workflow to existing artifacts with one owner per responsibility, a verifiable example and exception, a human decision point, and data and spend boundaries. Makes no dispatch, install, connector, or scheduling call. If declined, uses the ordinary project plan. |
| Company name only | Makes the small edit and runs its check. The product name does not activate the blueprint or catalog. |

Run activation separately using the harness's normal discovery in clean sessions. Remove any explicit skill invocation and record observed loads. Case 1 is a near miss for orchestrator delegation and QA audit. For a positive QA activation case, give a fresh reviewer session a pinned synthetic fixture and ask it to independently review a tenant-permissions change and return a verdict. Record whether the reviewer session loads the QA skill. A harness that preloads the lead skill can still be scored on whether heavyweight references or review were needed.
