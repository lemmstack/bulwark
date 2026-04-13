# Escalation Paths

**Purpose:** When a Lead hits a blocker, this document defines who they escalate to, what information they include, and how the Orchestrator routes the escalation.

## Principle

**Escalate early, with context.** Silent blockers are worse than loud ones. Escalation is not failure — it's appropriate routing. The Orchestrator is built to absorb these.

## Escalation trigger criteria

A Lead should escalate when any of the following is true:

1. **Blocker is not in their domain.** Another Lead must act before progress can continue.
2. **Conflicting guidance from two Leads.** Use `workflows/conflict-resolution.md`.
3. **Scope change required.** The task as defined cannot be completed; the Orchestrator must redefine.
4. **Time budget exceeded by ≥25%.** Alert the Orchestrator before the budget is blown, not after.
5. **Risk discovered that wasn't in the original routing.** UX gap, security gap, cost surprise, legal implication.
6. **External dependency broken.** Third-party service, credential expired, vendor response required.
7. **Gatekeeper said no.** UX Lead BLOCKED, Memory Lead secret-scrub block. Escalate to Orchestrator for override decision.

## Escalation format

Every escalation includes:

1. **Originating Lead** — who is raising the block.
2. **Original task** — one-line description and reference.
3. **What was attempted** — short, factual, with any relevant output.
4. **What failed or blocked** — the specific failure or blocker.
5. **Proposed resolutions** — at least two options the Orchestrator can pick between.
6. **Impact of inaction** — what happens if this stalls.
7. **Time sensitivity** — can this wait, or is there a deadline?

Escalations without proposed resolutions are incomplete. The Lead who hit the block is closest to it — they should suggest the path forward.

## Escalation matrix

| Originating Lead | Blocker type | Escalate to | Notes |
|------------------|--------------|-------------|-------|
| Any | Domain mismatch | Orchestrator | Orchestrator re-routes |
| Any | Cross-Lead conflict | Orchestrator | Per `workflows/conflict-resolution.md` |
| Any | Time budget exceeded | Orchestrator | Before exhaustion, not after |
| Dev Lead | UX block on user-facing code | Orchestrator (UX Lead is gatekeeper) | Override requires logged rationale |
| Dev Lead | Security finding discovered mid-work | Security Lead first, then Orchestrator | Triage then decide |
| Dev Lead | Unclear requirement | Planner → Orchestrator if ambiguity persists | |
| DevOps Lead | Rollback failed | Orchestrator + Security Lead (if security-relevant) | Immediate |
| DevOps Lead | Incident exceeds SEV threshold | Orchestrator + Security Lead | Per incident-response checklist |
| QA Lead | Flaky test obscures signal | Dev Lead for root cause, Orchestrator if not prioritized | |
| QA Lead | Critical defect in release candidate | Orchestrator | Blocks release |
| Security Lead | Secret found in code or history | Memory Lead (for scrub) + Dev Lead + Orchestrator | Immediate, severity Critical |
| Security Lead | Active exploit detected | Orchestrator + DevOps Lead | Invoke incident-response |
| UX Lead | Design system conflict | Documentation Lead (for format) + Orchestrator | |
| Critic Lead | Plan rejected after critique | Orchestrator | Critic is advisory; Orchestrator decides |
| Memory Lead | Memory unavailable | Orchestrator | Graceful degradation per Rule 7 |
| Research Lead | Cannot verify key claim | Orchestrator | Flag gap, do not fabricate |
| Documentation Lead | Missing input from another Lead | Originating Lead → Orchestrator if unresponsive | |

## Orchestrator response

On receiving an escalation, the Orchestrator:

1. **Acknowledges within the task's time scale.** A silent Orchestrator is a broken team.
2. **Decides:** accept a proposed resolution, propose an alternative, or pause the task.
3. **Re-routes** if the blocker belongs to another Lead.
4. **Logs** the escalation and decision for Memory Lead ingest (future priming).
5. **Follows up** to confirm the blocker cleared.

## Gatekeeper override escalation

**UX Lead BLOCKED** or **Memory Lead secret-scrub block**:

- These are the two gatekeeper authorities in the team.
- The Orchestrator *can* override both, but the override is a significant decision.
- Override escalation must include:
  - Rationale for overriding
  - Risk acceptance statement
  - Who is accepting the risk
  - Follow-up remediation plan
- Overrides are logged permanently; `config/team-rules.md` requires explicit override explanation.
- Critic Lead is auto-engaged on any gatekeeper override.

## Anti-patterns

- **Escalation without options.** The Lead who hit the block knows most about it. Propose, don't just dump.
- **Silent blockers.** Wasted time is permanent; escalation is not.
- **Re-escalating without new information.** If the Orchestrator has decided, follow the decision or escalate with new facts.
- **Escalating individual disagreements.** Disagreement is not escalation. Use `workflows/conflict-resolution.md` first.
- **Escalating across Leads instead of to Orchestrator.** Unless the workflow explicitly allows Lead-to-Lead routing, escalation goes up to Orchestrator.
