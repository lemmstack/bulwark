# Assumption Challenging Playbook

**Owner:** Critic Lead.
**Purpose:** Surface and attack hidden premises in a plan, design, or decision. Assumptions go unexamined until they fail; this playbook forces examination up front.

## Step 1: Enumerate stated assumptions

Read the plan. List every claim of the form:

- "We assume..."
- "Given that..."
- "Since X is true..."
- "If the user..."

These are the easy ones. Start here.

## Step 2: Enumerate *hidden* assumptions

Harder. Look for:

- **Load assumptions.** What throughput, latency, concurrency is the plan designed for?
- **Data assumptions.** Schema shape, data volumes, data quality.
- **User assumptions.** Device, network, language, ability.
- **Team assumptions.** Skills, availability, continuity.
- **Timeline assumptions.** Any "by next quarter" implies an assumption about priority stability.
- **Dependency assumptions.** Upstream service uptime, third-party API stability, vendor support.
- **Cost assumptions.** Budget, cloud spend, opportunity cost.
- **Reversibility assumptions.** The plan treats X as reversible - is it?
- **Security assumptions.** Trust boundaries, attacker capability, insider risk.
- **Compliance assumptions.** Regulatory regime is stable, no new audits.

For each, write the assumption as a concrete claim: "We assume concurrent users never exceed 1,000."

## Step 3: Rate each assumption

- **Confidence** (low / medium / high) - how confident are we this holds?
- **Blast radius if wrong** (low / medium / high / catastrophic)
- **Observability** (how would we know it was wrong?)

The dangerous quadrant is **low confidence, high blast radius, low observability**. These are the blind spots.

## Step 4: Attack the weakest assumptions

For the weakest assumptions, ask:

1. **What would make this false?** - Change in scale, change in users, change in regulation, change in threat model.
2. **Has this ever been false?** - Historical precedent, incidents, post-mortems. Query Memory Lead.
3. **What else in the plan depends on this?** - Trace the dependency fan-out. If one assumption collapses, how many other decisions collapse with it?
4. **Can the plan tolerate this being wrong?** - Test for graceful degradation vs hard failure.
5. **Can the plan be restructured to not depend on this assumption?** - Remove the dependency instead of defending the assumption.

## Step 5: Ask the "why do you think X is true" question

For each remaining assumption, force the author to cite evidence:

- Observed data from production / telemetry
- Industry benchmarks with sources
- Prior team experience (with ADR or post-mortem references)
- Expert opinion (with citation)
- Assumption of convenience (no evidence, but it makes the plan simpler)

Assumptions backed only by "it makes the plan simpler" are flags. They may still be acceptable, but they must be explicit.

## Step 6: Document findings

Use `skills/templates/critique-report.md`. For each challenged assumption:

- The assumption (verbatim or reconstructed)
- The evidence
- Confidence rating
- Blast radius if wrong
- Proposed action (accept, mitigate, remove dependency, gather more evidence)

## Step 7: Hand back

Hand findings to:

- **Planner** - for plan amendments
- **Orchestrator** - for risk acceptance decisions
- **Memory Lead** - for storing the challenged assumptions as historical context

## Example

**Plan:** "Migrate the queue from RabbitMQ to Kafka to support higher throughput."

**Hidden assumptions:**

1. "Current throughput is the bottleneck." - Have we profiled? (Evidence: low)
2. "Kafka will be operationally similar for our team." - Has the team run Kafka? (Evidence: no)
3. "Existing consumers can be ported in one pass." - Have we inventoried? (Evidence: low)
4. "The migration can happen without a maintenance window." - Realistic? (Evidence: no)
5. "Ordering guarantees required by current consumers are preserved by Kafka partitioning." - Confirmed? (Evidence: unclear)

Challenging these before writing a single line of code saves months of rework.

## Common pitfalls

- **Only listing stated assumptions.** The dangerous ones are always hidden.
- **Attacking the author.** Critique ideas, not people (`agents/10-critic-lead.md` Rule 1).
- **Demanding perfection.** Some assumptions must be accepted; the goal is informed acceptance, not zero-risk.
- **No action items.** A list of challenged assumptions without proposed actions is noise.
