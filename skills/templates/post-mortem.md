# Post-Mortem: [Incident Title]

**Authors:** DevOps Lead + Security Lead (if security-relevant)
**Date of incident:** YYYY-MM-DD
**Date of post-mortem:** YYYY-MM-DD
**Severity:** SEV-1 | SEV-2 | SEV-3 | SEV-4
**Related checklists:** `skills/checklists/incident-response-checklist.md`
**Related playbook:** `skills/playbooks/root-cause-analysis.md`

## Blameless statement

This post-mortem is blameless per `config/team-rules.md`. Individuals acted on the information they had. The goal is to understand and improve the system, not assign blame.

## Summary

[One paragraph. What happened, who was affected, what the resolution was.]

## Impact

- **Start:** [timestamp UTC]
- **End:** [timestamp UTC]
- **Duration:** [hours:minutes]
- **Users affected:** [count or percentage]
- **Services affected:** [list]
- **Data loss:** [none / partial / total — details]
- **Financial impact:** [if known]

## Timeline

| Time (UTC) | Event | Source |
|------------|-------|--------|

(Reconstruct from logs and chat, not memory.)

## Root cause analysis

[Per `skills/playbooks/root-cause-analysis.md`. Use 5-whys, fishbone, or both.]

### Contributing causes

1. [Cause] — why it wasn't prevented
2. [Cause] — why it wasn't prevented
3. [Cause] — why it wasn't prevented

### Systemic factors

[Why did the system allow this combination to produce an incident?]

## What went well

- [The parts of the response that worked]

## What went badly

- [Detection gaps]
- [Response gaps]
- [Communication gaps]
- [Tooling gaps]

## What we got lucky on

[Things that could have been much worse. Naming them prevents relying on luck next time.]

## Action items

| # | Action | Type | Owner | Due | Status |
|---|--------|------|-------|-----|--------|
| 1 | | Prevent / Detect / Respond | | | |

(Every contributing cause must have at least one action item. Actions must have owners and dates.)

## Critic Lead pre-mortem of action items

[Critic Lead asks: will these action items actually prevent recurrence, or are they symptom treatment? Include Critic findings.]

## Memory ingest

- **Lessons stored:** [list of lesson statements]
- **Patterns flagged for Deep Dream:** [list]

## Communications

- **Status page updates:** [count, links]
- **Customer communications:** [summary]
- **Internal notifications:** [channels, timing]

## Appendix

- **Logs:** [links]
- **Graphs:** [links]
- **Related incidents:** [links]
- **Related ADRs:** [links]
