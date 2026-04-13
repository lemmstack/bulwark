# Security Triage Checklist

**Primary user:** Security Lead.
**Gate:** Every security finding passes through this checklist before being assigned, escalated, or closed.

## 1. Verification

1. Is the finding reproducible? (Provide steps.)
2. Has the finding been confirmed by at least one method other than the original scanner?
3. Is the finding a known false positive pattern? If yes, move to suppression list with justification and expiry.

## 2. Scope

4. What asset is affected? (Repo, service, environment.)
5. What commit/version introduced the finding (if known)?
6. Is this a pre-production or production finding?
7. Are other assets likely affected by the same root cause?

## 3. Severity scoring

8. Has CVSS v3 been calculated? (See `skills/playbooks/cvss-v3-scoring.md`.)
9. Is the calculated severity Critical, High, Medium, or Low?
10. Does the exploitability rating reflect the actual environment (not just the abstract score)?
11. Is the finding on the CISA KEV list? (If yes, escalate severity regardless of CVSS.)

## 4. Blast radius

12. What's the worst-case impact if exploited? (Data loss, service down, privilege escalation, lateral movement.)
13. How many users/records are potentially affected?
14. Does the finding touch PII, credentials, or regulated data?

## 5. Ownership

15. Which Lead owns the affected asset? (Usually Dev Lead or DevOps Lead.)
16. Has the owner been notified with the finding and suggested remediation?
17. Is there an ETA for remediation based on severity tier?
    - Critical: immediate (same day)
    - High: next business day
    - Medium: next sprint
    - Low: next release

## 6. Communication

18. Has the Orchestrator been notified for Critical findings?
19. Should customers be notified? (Coordinate with Documentation Lead for wording.)
20. Is responsible disclosure required for third-party vulnerabilities?

## 7. Tracking

21. Has the finding been logged with a unique ID?
22. Is the finding linked to its remediation PR/issue once work starts?
23. On closure: has the fix been verified by rescanning?

## 8. Learning

24. Has the finding been ingested by Memory Lead for pattern analysis?
25. Is this a recurring pattern? If yes, flag for Deep Dream cycle.

**Template:** use `skills/templates/security-finding.md` for the written finding.
