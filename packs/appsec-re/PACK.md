# Extension Pack: Defensive Application Security (`appsec-re`)

Opt in when a project needs additional application, dependency, or artifact checks. Use the [defensive audit sub-skill](../../skills/sector-qa-security/references/defensive-audit.md) to select checks by risk and record the evidence. The pack identifier stays the same for existing project configurations.

| Surface | Candidate |
| --- | --- |
| Secrets in repository files or history | Gitleaks or an approved equivalent |
| Known advisories in locked dependencies | OSV-Scanner or the approved ecosystem tool |
| Container images and infrastructure configuration | Trivy or the approved artifact scanner |
| Source analysis | Semgrep or CodeQL with a relevant, approved ruleset |

This pack adds guidance and does not install or activate scanners. See the [tooling review](../../docs/DEFENSIVE_SECURITY_TOOLS.md) for adoption and evaluation evidence.
