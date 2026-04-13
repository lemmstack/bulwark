# Pre-Release Checklist

**Primary user:** Orchestrator.
**Gate:** No release ships until every applicable item is `yes` or waived with Orchestrator rationale.

## 1. Scope freeze

1. Has the release scope been frozen (no in-flight changes merging during the release window)?
2. Is the list of included issues / PRs final and published?
3. Has every included change satisfied the pre-merge checklist?

## 2. Quality (QA Lead)

4. Has the QA Lead run the full regression suite?
5. Are all Critical and High defects either fixed or explicitly deferred with Orchestrator approval?
6. Has the accessibility test suite passed (for user-facing changes)?

## 3. Security (Security Lead)

7. Has a release-level security scan been completed (SAST, DAST, dependency, secrets)?
8. Are there any Critical or High findings? If yes, resolved or waived?
9. Has the supply chain report for the release been generated?

## 4. UX (UX Lead)

10. Has the UX Lead signed off on all user-facing changes in the release?
11. Is the accessibility conformance statement updated?

## 5. Documentation (Documentation Lead)

12. Is the changelog finalized and accurate?
13. Is the migration guide written (if there are breaking changes)?
14. Are API references updated?
15. Are release notes drafted, reviewed, and ready to publish?
16. Is the terminology glossary updated for any new concepts?

## 6. Ops readiness (DevOps Lead)

17. Has the pre-deploy checklist been satisfied?
18. Is the deployment window scheduled and communicated?
19. Is the rollback plan current?
20. Is the on-call rotation confirmed for the release window?

## 7. Memory (Memory Lead)

21. Have release-level lessons from the previous release been reviewed?
22. Are the release decisions captured for future priming?

## 8. Critic engagement

23. Has the Critic Lead reviewed the release for blind spots?
24. Have pre-mortem findings been addressed or explicitly accepted?

## Waiver rule

The Orchestrator may waive any item but must log rationale in the release ticket. Waivers of security (items 7–9) or UX sign-off (items 10–11) for public releases require Critic Lead review.
