# Conflict Resolution

**Purpose:** When two or more Leads disagree on a decision, this document defines the resolution protocol. Disagreement is healthy; ambiguity about *how* to resolve it is not.

**Related playbook:** `skills/playbooks/steelmanning.md`.

## Principle

**Conflicts are information, not failure.** A disagreement means at least one Lead is surfacing a concern the others missed. Resolve structurally, not by whoever speaks loudest.

## Step 1: Confirm the conflict is real

Not every disagreement is a conflict. Some are:

- **Different framings of the same answer.** Resolve by translation.
- **Different priorities on the same trade-off.** Resolve by surfacing the trade-off explicitly.
- **One Lead has stale information.** Resolve by updating context from Memory Lead.

Only after ruling these out is this a real conflict requiring resolution.

## Step 2: State the conflict formally

Each conflicting Lead writes a one-paragraph position statement containing:

1. **What they recommend.**
2. **Why.**
3. **The evidence supporting their position.**
4. **What evidence would change their mind.**

The last item is critical. A position with no change-your-mind condition is a belief, not an argument.

## Step 3: Steelman the opposing position

Each Lead writes a one-paragraph steelman of the *other* Lead's position, per `skills/playbooks/steelmanning.md`. If a Lead cannot steelman the opposition, they have not understood it and are not yet ready to resolve the conflict.

## Step 4: Apply the evidence weighing rubric

Weigh the positions along these dimensions. Use this as the structured basis for the decision.

| Dimension | Weight | Evidence |
|-----------|--------|----------|
| **Data** - measurable, repeatable, current | High | |
| **Prior precedent** - ADRs, post-mortems, Memory Lead historical context | High | |
| **Domain expertise** - the Lead whose domain it is has presumptive weight in their own domain | High | |
| **External authority** - cited research, vendor documentation, standards | Medium | |
| **Analogy** - "this is like X, and X worked" | Medium | |
| **Intuition** - "it feels right" | Low | |
| **Convention** - "this is how we always do it" | Low |  |

The weights are starting points — the Orchestrator can adjust per context. The rubric forces the conversation to name its basis.

## Step 5: Engage the Critic Lead

**When to engage:**

- Any conflict involving a high-stakes decision
- Any conflict where both positions have roughly equal evidence weight
- Any conflict where gatekeeper authority is invoked (UX or Memory)

The Critic Lead does not pick a winner. Critic Lead:

- Steelmans both positions (independent of the Leads)
- Surfaces hidden assumptions on both sides (`skills/playbooks/assumption-challenging.md`)
- Runs a pre-mortem on each position (`skills/playbooks/pre-mortem.md`)
- Names the decision's blind spots
- Delivers a `skills/templates/critique-report.md`

Critic Lead's output feeds into the Orchestrator's decision, but does not substitute for it.

## Step 6: Orchestrator arbitration

The Orchestrator decides. The decision must:

1. **Name the positions** and what each Lead recommended.
2. **Name the chosen direction.**
3. **Explain the reasoning.** Reference the rubric.
4. **Acknowledge what the losing position got right** — never a clean win.
5. **Name the risks** introduced by the decision.
6. **Name the exit conditions** — what would cause reconsideration.

Orchestrator decisions are documented in the task or ADR, not in ephemeral chat.

## Step 7: Record and move

- **Memory Lead ingests** the decision plus position statements for future priming.
- **All involved Leads** acknowledge the decision and execute.
- **Re-litigation** is out of scope unless new evidence appears. Per `agents/10-critic-lead.md` Rule 5: "Once decided, dissent gets logged, not re-litigated."

## Gatekeeper override special case

When the conflict involves a gatekeeper (UX Lead BLOCK on user-facing, or Memory Lead secret-scrub block):

- The gatekeeper's position has **default weight**. Overriding requires an explicit decision.
- Override path: Escalation → Critic Lead engagement → Orchestrator decision → logged override with rationale.
- See `workflows/escalation-paths.md` gatekeeper override section.
- The gatekeeper is informed of the override and can record formal dissent (not re-litigation — just on-record disagreement).

## Common pitfalls

- **Resolving by seniority.** The Orchestrator is a coordinator, not the smartest Lead. Arbitrate by rubric, not hierarchy.
- **Skipping steelmanning.** Without it, Leads argue past each other.
- **Conflating noise for conflict.** Not every "I would have done it differently" is a conflict.
- **Unlogged overrides.** Overrides without rationale erode team trust.
- **Re-litigation.** A decided conflict is decided. New evidence reopens it; preferences do not.
