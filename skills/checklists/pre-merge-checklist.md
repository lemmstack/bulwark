# Pre-Merge Checklist

**Primary users:** Dev Lead, Orchestrator.
**Gate:** No PR merges until every applicable item is `yes` or explicitly waived with Orchestrator rationale.

## 1. Build & tests

1. Does the branch build cleanly from a fresh checkout?
2. Do all unit tests pass?
3. Do all integration tests pass (if present)?
4. Has the QA Lead run the applicable test plan and reported `PASS`?
5. Has code coverage stayed at or above the previous baseline?

## 2. Code quality

6. Has the Dev Lead self-reviewed the diff at least once?
7. Are linter and formatter clean?
8. Are all TODO/FIXME comments in the diff either resolved or tracked in an issue?
9. Is the diff scoped to the task (no drive-by refactors, no unrelated changes)?

## 3. Security (Security Lead)

10. Has the Security Lead scanned the diff for SAST findings?
11. Are there any Critical or High findings? If yes, are they resolved or explicitly waived?
12. Has a secret scan run and returned clean?
13. Does any new dependency pass the supply-chain review?

## 4. UX (UX Lead — only if diff touches user-facing surfaces)

14. Has the UX Lead reviewed the change?
15. Is the UX Lead sign-off status `APPROVED` or `APPROVED WITH CHANGES`?
16. Have accessibility floors (WCAG 2.2 AA) been met for the changed surfaces?
17. If any `BLOCKED` status from UX Lead is overridden, has the Orchestrator logged rationale?

## 5. Documentation (Documentation Lead)

18. Have user-facing docs been updated to match the change?
19. Has the changelog been updated?
20. Are API references still accurate?

## 6. Memory (Memory Lead)

21. Have any new decisions, patterns, or lessons been captured for Memory Lead ingest?
22. Has the diff been checked for secrets that must not be persisted?

## 7. Ops readiness (DevOps Lead — only if diff affects runtime)

23. Is there a rollback plan for this change?
24. Are monitoring and alerts in place for new code paths?

## Waiver rule

Any `no` answer that the Orchestrator chooses to proceed past must be logged as an override in the PR description with the item number and rationale. Overrides are visible to every Lead on the next task.
