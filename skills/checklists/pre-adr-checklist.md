# Pre-ADR Checklist

**Primary user:** Planner.
**Gate:** No Architecture Decision Record is locked until every item is answered.

## 1. Problem framing

1. Is the problem statement written in one paragraph that a new team member can understand?
2. Are the forcing functions (constraints, deadlines, invariants) explicit?
3. Is the "do nothing" option documented as a baseline?

## 2. Alternatives

4. Are at least two alternatives beyond the recommended approach documented?
5. Has each alternative been **steelmanned** (see `skills/playbooks/steelmanning.md`) — not strawmanned?
6. Is the comparison rubric (latency, cost, complexity, reversibility, etc.) explicit and consistent across alternatives?

## 3. Critic engagement

7. Has the Critic Lead been invoked on this decision?
8. Has the Critic Lead's pre-mortem been reviewed and either addressed or explicitly accepted?
9. Have assumptions flagged by the Critic Lead been cited in the ADR?

## 4. Memory query

10. Has the Memory Lead been queried for prior decisions in this area?
11. If a similar decision exists, does the ADR explain why the prior decision no longer applies (or why it still does)?
12. If lessons from prior post-mortems apply, are they cited?

## 5. Cross-Lead review

13. If the decision affects user-facing surfaces, has the UX Lead reviewed?
14. If the decision affects security posture, has the Security Lead reviewed?
15. If the decision affects infrastructure, has the DevOps Lead reviewed?
16. If the decision affects test strategy, has the QA Lead reviewed?

## 6. Reversibility

17. Is the decision reversible? If no, is the irreversibility explicit in the ADR?
18. Are the exit conditions documented (what would cause us to reconsider)?
19. What's the blast radius if this decision turns out to be wrong?

## 7. Consequences

20. Are the expected positive and negative consequences listed?
21. Is there a follow-up action list (what needs to happen because of this decision)?

## Waiver rule

A Planner may not waive items 7–9 (Critic engagement). The Orchestrator must document any waiver of items 13–16 with explicit rationale.

**Template:** use `skills/templates/adr.md` for the final ADR.
