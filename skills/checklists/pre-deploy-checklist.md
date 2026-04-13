# Pre-Deploy Checklist

**Primary user:** DevOps Lead.
**Gate:** No deployment proceeds until every applicable item is `yes` or explicitly waived.

## 1. Artifact readiness

1. Is the deployment artifact built from a known, tagged commit on a protected branch?
2. Does the artifact checksum match the build pipeline output?
3. Have all required build attestations (SBOM, provenance) been produced?

## 2. Pipeline gates

4. Did the Security Lead's pipeline scans return no Critical findings?
5. Did the QA Lead's test suite return `PASS` for the artifact?
6. Has the pre-merge checklist been satisfied for every commit going out?

## 3. Rollback readiness

7. Is the rollback path tested within the last 30 days?
8. Is the previous known-good artifact still available in the registry?
9. Is the rollback runbook up to date and linked in the deploy ticket?
10. Is the rollback window (max acceptable time to roll back) agreed with the Orchestrator?

## 4. Observability

11. Are metrics, logs, and traces wired for every new service/endpoint?
12. Are alerts defined for the change's failure modes?
13. Is the on-call rotation covered for the deploy window?
14. Is the dashboard link for this change in the deploy ticket?

## 5. Canary / progressive rollout

15. Is there a canary plan (percentage, duration, success criteria)?
16. Are automated rollback triggers defined (error rate, latency, saturation)?
17. Has the canary target environment matched production capacity profile?

## 6. Infrastructure

18. Has the IaC change been scanned (Security Lead) and returned clean?
19. Are all required cloud permissions in place for the new resources?
20. Are cost estimates for new resources within the budget envelope?

## 7. Change communication

21. Has the deploy window been announced to stakeholders?
22. Is there a status page or internal channel where progress will be reported?
23. Has the Documentation Lead published release notes?

## Waiver rule

Any `no` that the Orchestrator approves must be logged in the deploy ticket with item number and rationale. Waivers involving rollback readiness require explicit Critic Lead review.
