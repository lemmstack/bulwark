# Handoff Checklist

**Primary users:** All Leads.
**Gate:** A Lead-to-Lead handoff is not complete until every item is satisfied.

## 1. Artifact location

1. Is the artifact in a stable, referenceable location (file path, commit SHA, URL)?
2. Is the location documented in the handoff message (not just "you know where")?
3. Has the artifact been saved in a format the receiving Lead can actually read?

## 2. Required fields

4. Does the artifact follow the template specified in `skills/templates/` for this deliverable?
5. Are all required fields populated? (No `TBD` or `TODO` in required sections.)
6. Is the scope explicit? (What's in and what's out.)
7. Is the intended audience named?

## 3. Context

8. Is the original task description referenced?
9. Are prior related decisions or ADRs linked?
10. Has the Memory Lead been queried for relevant prior context and is that referenced?

## 4. Provenance

11. Is the authoring Lead named?
12. Is the timestamp present?
13. Are sources cited for factual claims? (`config/team-rules.md` requires this.)
14. If outputs from other Leads were consumed, are they credited?

## 5. Decision points

15. Are open questions called out in a separate section?
16. Is each open question routed to a specific Lead or marked "needs Orchestrator decision"?
17. Is the "what the receiver should do next" section explicit?

## 6. Acknowledgment

18. Has the receiving Lead been notified with the artifact location?
19. Has the receiving Lead acknowledged receipt? (Implicit via next action is fine; explicit is better.)
20. If no acknowledgment within the task's time budget, has the Orchestrator been informed?

## 7. Blockers

21. Are any blockers the receiver will hit documented?
22. Has the handing-off Lead suggested which Lead to consult for each blocker?

**Related workflow:** `workflows/handoff-protocols.md` — the canonical contract for each Lead-to-Lead handoff.
