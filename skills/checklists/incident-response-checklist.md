# Incident Response Checklist

**Primary users:** DevOps Lead, Security Lead.
**Gate:** Every active incident follows this checklist in order. Do not skip ahead.

## Phase 1: Identify (first 5 minutes)

1. Is the incident confirmed (not a false alarm)?
2. What is the observable symptom? (customer impact, error rate, service down, etc.)
3. When did it start? (Timestamp, from monitoring/logs, not memory.)
4. Who is on point for coordination? Name this person explicitly.
5. Is the incident security-related? If yes, the Security Lead takes lead; DevOps Lead supports.
6. Has the incident been declared in the agreed-upon channel?

## Phase 2: Contain (next 10 minutes)

7. Is the blast radius understood? (Which users, services, regions.)
8. Can the change that caused this be rolled back? If yes, initiate rollback now.
9. Can the blast radius be reduced via feature flag, rate limit, or traffic shift?
10. If the incident is security-related: have affected credentials been rotated?
11. Have we stopped new damage from occurring? (Rolled back, shut down, isolated.)

## Phase 3: Communicate

12. Has a status page update or internal notification been posted?
13. Is there a single source of truth (war room channel, ticket) for updates?
14. Is the update cadence agreed (e.g., every 15 minutes)?
15. Who is the customer-facing communicator? (Not the same person as the technical lead.)
16. Have dependent teams been notified?

## Phase 4: Recover

17. What is the recovery plan? (Write it down before executing.)
18. Is the recovery plan reviewed by at least one other Lead?
19. Has the recovery been executed and verified with fresh data (not cached dashboards)?
20. Are all monitors green for a sustained period (at least 15 minutes)?
21. Has the recovery been announced?

## Phase 5: Post-mortem (within 48 hours)

22. Has a blameless post-mortem been scheduled?
23. Is the timeline reconstructed from logs and chat, not memory?
24. Are root causes (plural) identified — not just the trigger?
25. Are action items assigned to Leads with due dates?
26. Has the Memory Lead ingested the post-mortem for future priming?
27. Has the Critic Lead been asked to pre-mortem the action items (did we actually fix the underlying issue)?

**Template:** use `skills/templates/post-mortem.md` for the written post-mortem.
**Related playbook:** `skills/playbooks/root-cause-analysis.md`.
