# Pre-Mortem Playbook

**Owner:** Critic Lead.
**Purpose:** Identify failure modes *before* committing to a plan by imagining it has already failed catastrophically.

A pre-mortem inverts retrospective thinking: instead of "why did this fail?" after the fact, ask "why *will* this fail?" before starting. It surfaces risks that optimism bias hides.

## When to run a pre-mortem

- Before an ADR is locked (`skills/checklists/pre-adr-checklist.md` item 8)
- Before a release (`skills/checklists/pre-release-checklist.md` item 24)
- On any high-stakes, irreversible, or production-affecting change
- On any plan the Orchestrator flags as ambitious or schedule-sensitive

## Step 1: Define the plan

State, in one paragraph, what the plan is and what success looks like. The plan must be specific enough to fail — vague plans cannot be pre-mortemed.

## Step 2: Time-travel

Tell the group:

> "It is six months from now. We executed this plan. It failed catastrophically. The user impact is severe, the team is embarrassed, and leadership is asking what went wrong. Walk me through what happened."

The key move is the **past tense**. "It failed" not "it might fail". Past tense defeats the tendency to defend the plan.

## Step 3: Generate failure stories

Each participant (or each Lead, in Bulwark's case) writes 3-5 failure stories individually, then shares. Individual generation first, then sharing, prevents anchoring.

Prompts:

- What is the most likely failure mode?
- What is the most embarrassing possible outcome?
- Which dependency is most likely to break?
- What did we misjudge about users?
- What did we misjudge about ourselves (team capacity, skill, attention)?
- What external event (competitor move, platform change, security incident) torpedoed us?
- What do we know that we pretended we didn't, to avoid dealing with it?

## Step 4: Cluster and score

Group similar failure stories. For each cluster, score:

- **Likelihood** (low / medium / high)
- **Impact** (low / medium / high / catastrophic)
- **Reversibility** (easy / hard / impossible)

A 2x2 of likelihood x impact gives you the priority quadrants. Anything high-impact + non-trivial likelihood gets addressed.

## Step 5: Propose mitigations

For each priority cluster, propose one or more mitigations:

- **Prevent** - change the plan so this failure becomes impossible
- **Detect** - add monitoring so we catch the failure early
- **Respond** - pre-write the runbook for when this failure happens
- **Accept** - explicitly decide to accept the risk with rationale

Every accepted risk must have a named accepter (usually the Orchestrator).

## Step 6: Amend the plan

Mitigations become work items added to the plan. If the plan cannot accommodate the mitigations, that's a signal to rework the plan, not to drop the mitigations.

## Step 7: Write the report

Use `skills/templates/critique-report.md`. Include:

- The plan being pre-mortemed
- Failure stories (raw, not sanitized)
- Clustering and scoring
- Prioritized mitigations with owners
- Accepted risks with accepter

## Common pitfalls

- **Optimism creep.** Participants defend the plan instead of attacking it. Enforce past tense and personal failure stories.
- **Too broad.** "It failed because it was hard" is not a failure story. Demand specificity.
- **Group generation first.** Anchoring kills creativity. Individual lists first, always.
- **Mitigation theater.** Mitigations that aren't actually executed are worse than no mitigation. Each mitigation must have an owner and an ETA.
- **No accepted risks.** If everything is mitigated, the list is incomplete. Some risks get accepted; name them.
