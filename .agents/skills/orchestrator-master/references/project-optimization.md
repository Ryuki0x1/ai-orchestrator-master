# Project optimization checklist

Screen this catalog when writing the first PRD or project plan. Revisit the affected sections when the delivery target, workload, data, or trust boundary changes, at the first working slice, and before release. Use the existing PRD or `.t3/PROJECT_READINESS.md` as the decision record and link to it from the handoff. For small projects, group related exclusions and record why. Keep the record short enough to resume from.

The review is required for project planning; the techniques below are conditional. For each applicable item, record **Keep** (already covered), **Adopt**, **Defer** (with a trigger to revisit), or **N/A** (with a reason). Keep the decision separate from the observed verification state. Required safeguards and acceptance checks come from the project's requirements and risk review.

## Compare options and verify the decision

1. **Establish the baseline.** Name the affected user journey or system boundary, the problem, the environment and expected load, and the outcome or threshold that matters. Record the current measurement or mark it unknown. Use representative workloads and synthetic data where possible.
2. **Compare feasible options.** Include the current or simplest viable approach. Compare expected benefit, compatibility, correctness, privacy, failure modes, cost, maintenance, and ease of rollback. Check primary documentation for the versions and target in use. Use independent measurements or maintainer issue records where relevant and corroborate any claim that drives the choice. Testimonials, benchmark claims, and vendor docs can inform a choice; record local evidence separately.
3. **Probe before committing.** For a material choice, test a bounded slice against the baseline under the same conditions. Record commands, fixture or workload, tested revision, environment, outcome, and limits. Include a negative or degraded case. When a probe cannot run, record the missing evidence and a follow-up owner; label the benefit unverified.
4. **Review and own the outcome.** Put the selected requirement, proof, failure behavior, and rollback or revisit trigger into the project record and worker brief. Give the reviewer the comparison, pinned scope, observed results and unresolved risks. Use the existing Gate 0/1/2 process. Material trust, money, migration, concurrency, or contract risks require independent review. A required check that fails or lacks evidence still blocks readiness.
5. **Look for similar gaps as the system takes shape.** Inspect new interfaces, dependencies and external services. Consult the relevant platform docs, standards or operational guidance. Add only findings that map to a project risk or user outcome, with an evidence source and a verification method. Reuse the same record instead of creating another checklist for each feature.

For example, if a query is slow, compare the existing query with a rewrite or index before adding Redis. Keep a query-only solution if it meets the latency target and preserves behavior. If Redis still looks worthwhile, measure its benefit against that improved baseline and verify invalidation and cache-outage behavior before adoption.

## Performance

| Option to consider | What to verify |
| --- | --- |
| Redis or another cache | Compare uncached and simpler cache options. Measure hit and miss latency, hit rate, stale reads, invalidation, tenant isolation and behavior when the cache is down. |
| Debounce search | Compare requests per interaction and time to useful results. Verify that stale responses cannot supersede newer ones and clearing the box works. |
| Lazy-load offscreen images | Verify offscreen requests are deferred and the main visible image still loads promptly. |
| WebP or another image format | Compare transfer size, visual quality and decode behavior. Verify fallback where the audience requires it. |
| API pagination | Check limits, stable order, first and last pages, and duplicates or omissions under expected data changes. |
| Eliminate N+1 queries | Count queries with realistic list sizes. Compare eager loading, batching, a query rewrite or an index where relevant. Check that results stay equivalent. |
| Brotli for compatible responses | Check response encoding and fallback. Measure bytes and CPU overhead under representative load. |
| Performance budgets | Measure p95 API latency under a defined workload and track regressions. On web, select relevant Core Web Vitals and keep lab and field evidence distinct. |

## User experience and discoverability

| Option to consider | What to verify |
| --- | --- |
| Skeleton loaders and loading, empty, error, 404 and 500 states | Exercise slow, absent, and failed data. Distinguish an empty result from a failure, provide useful recovery, and check status and focus behavior. |
| Optimistic UI | Test rejection, duplicate actions and reconciliation with the server. Use confirmed state where premature success would mislead users. |
| Prevent layout shifts | Reserve space for late content and measure layout stability. Test responsive layouts with real content on representative viewports and slow networks. |
| Smooth transitions and accessibility | Verify reduced motion, keyboard navigation, focus, contrast and accessible names. Combine automated checks with manual use of key flows. |
| SEO and answer-engine discoverability for public pages | Verify crawl/index intent, canonical URLs, sitemap, robots.txt and applicable structured data. Check social previews, Open Graph images and favicon. Record observed indexing or rendering evidence separately from ranking claims. |
| Analytics | Define useful events, verify accuracy and account for consent and data minimization where applicable. |

## Security and privacy

| Option to consider | What to verify |
| --- | --- |
| Argon2id for application-managed passwords | Compare a maintained password-hashing library with managed identity if feasible. Check supported parameters, upgrade behavior, login load, password reset and email verification where offered. |
| Keep API keys server-side and out of the repo | Check client output, artifacts and logs. Rotate exposed keys through the owning system and verify revocation and replacement. |
| RBAC and endpoint authorization | Define a role and resource matrix. Exercise allowed and denied actions, including tenant isolation, with synthetic fixtures. |
| Prevent SQL injection | Use parameterized queries and safe library APIs. Review data access code and verify inputs remain data through the normal interfaces. |
| Rate limiting and secure cookies | Test intended limits and recovery under synthetic load. Verify applicable cookie flags, scope, expiry, logout and session invalidation. |
| Dependency review | Inspect versions, maintenance, licenses and relevant advisories. Verify fixes against the installed or shipped dependencies. |
| Privacy controls and product disclosures | Determine applicable privacy policy, terms and cookie consent needs. Verify retention, access/export, account and data deletion, and audit redaction where relevant. |
| Domain, HTTPS and email authentication | Check certificate provisioning and renewal for hosted systems. Verify SPF, DKIM and DMARC alignment and delivery when the project sends email. |

## Scale and cost

| Option to consider | What to verify |
| --- | --- |
| Horizontal scaling, stateless servers and load balancing | Compare with a single instance or managed platform baseline. Verify sessions, shared state, readiness probes, instance loss, concurrency and cost under representative load. |
| Queue heavy work | Compare with bounded synchronous processing or a platform job. Verify backpressure, retries, failed-job handling and recovery without losing work. |
| Circuit breakers and API timeouts | Simulate a slow or failed dependency in a test fixture. Verify bounded latency, recovery and safe fallback or error behavior. |
| Idempotency keys | Replay the same request and run concurrent duplicates. Confirm consistent results and a single intended side effect. |
| Spend limits and capacity | Define cost or usage budgets, limits and billing alerts. Check quota exhaustion behavior and cost at the expected workload. |

## Reliability and release

| Option to consider | What to verify |
| --- | --- |
| Automated backups and tested restore | Restore into an isolated target. Check integrity, backup retention and whether measured data loss and recovery time meet project objectives. |
| Structured logs, error tracking and OpenTelemetry traces | Verify redaction, correlation and trace continuity across applicable boundaries. Check that signals answer an operational question at a sustainable collection cost. |
| Uptime, performance monitoring and alerting | Verify signals and thresholds for latency, traffic, errors and saturation where relevant. Exercise routing and ownership of an actionable test alert. |
| CI/CD and unit, integration, smoke and regression tests | Run against a clean checkout and the shipped artifact where practical. Include failure cases and a reproducible first-use command. |
| Staging, rollback plan and automated rollback when justified | Exercise representative migrations and rollback in staging or a disposable environment. Record triggers and data compatibility limits. |
| README and operating instructions | Follow clean setup, first use, troubleshooting and recovery steps from the README. |

## AI features, when shipped

| Option to consider | What to verify |
| --- | --- |
| Evals and untrusted-input boundaries | Separate fixture tests from repeated live evals. Check that untrusted inputs cannot authorize tool actions or leak private data. |
| Model outage and overflow | Verify approved fallback or safe degraded mode, request and token limits, context overflow handling, and clear failure states. Record budget and tool permissions with results. |

## Starting references

- [AWS Well-Architected Framework](https://docs.aws.amazon.com/wellarchitected/latest/framework/framework.html) for architecture tradeoffs and risk review.
- [Web Vitals](https://web.dev/articles/vitals) for browser performance signals and [WCAG 2.2](https://www.w3.org/TR/WCAG22/) for accessibility criteria.
- [OWASP ASVS](https://asvs.owasp.org/) for defensive web application requirements and verification.
- [Google SRE monitoring guidance](https://sre.google/sre-book/monitoring-distributed-systems/) for service signals and alerting.
