# Security Finding: [Short Title]

**Finding ID:** SEC-YYYY-NNNN
**Status:** Open | Triaged | In Progress | Fixed | Accepted | Suppressed
**Reporter:** Security Lead
**Date found:** YYYY-MM-DD
**Date fixed:** YYYY-MM-DD
**Related playbooks:** `skills/playbooks/cvss-v3-scoring.md`, `skills/checklists/security-triage-checklist.md`

## Summary

[One sentence. What is the vulnerability.]

## Severity

- **CVSS v3.1 base score:** [0.0-10.0]
- **Vector:** `CVSS:3.1/AV:?/AC:?/PR:?/UI:?/S:?/C:?/I:?/A:?`
- **Severity tier:** Critical | High | Medium | Low
- **CISA KEV:** Yes | No
- **Environmental adjustment:** [if any]

## Affected asset

- **Repo / service:** [name]
- **Component / module:** [name]
- **File / line:** `path/to/file.ext:123`
- **Commit / version:** [SHA or version]
- **Environment:** [dev / staging / prod]

## Description

[Technical description of the vulnerability. What code does what when given what inputs.]

## Reproduction steps

1. [Step]
2. [Step]
3. [Observed bad outcome]

## Exploitability

- **Difficulty:** [easy / moderate / hard]
- **Prerequisites:** [auth, network position, specific inputs]
- **PoC:** [link or inline, sanitized]

## Impact

- **Confidentiality:** [None / Low / High]
- **Integrity:** [None / Low / High]
- **Availability:** [None / Low / High]
- **Blast radius:** [who/what is affected]
- **Regulated data involved:** [yes/no, which regime]

## Remediation

### Short-term
[What to do immediately — containment.]

### Long-term
[Code change, architectural fix, process change.]

### Owner
[Named Lead and person if known]

### ETA
[Per severity tier:
- Critical: same day
- High: next business day
- Medium: next sprint
- Low: next release]

## Verification

[How to verify the fix holds. Re-scan, regression test, purple team run.]

## Suppression (if applicable)

- **Reason:** [why this is suppressed]
- **Expiry:** YYYY-MM-DD
- **Approver:** [Lead name]

## References

- Related findings: [list]
- CVE / CWE: [if applicable]
- External advisories: [links]
