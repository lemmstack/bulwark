# Retry and Recovery

**Purpose:** When a Lead fails, times out, or produces garbage, this document defines the retry policy, fallback Lead selection, and human escalation triggers.

## Failure modes

1. **Timeout** — the Lead didn't return within the budget.
2. **Error** — the Lead returned an explicit failure.
3. **Garbage output** — the Lead returned something that doesn't match the expected template or is internally incoherent.
4. **Wrong scope** — the Lead interpreted the task differently than intended.
5. **Refusal** — the Lead refused to execute (e.g., security refusal, ethics refusal, policy constraint).
6. **Dependency failure** — the Lead couldn't complete because an upstream Lead failed.

Each mode has a different recovery.

## Step 1: Diagnose before retrying

Do not retry blindly. Read the failure:

- What mode is it? (Use the list above.)
- What did the Lead report?
- What state is the workspace in? (Files modified, locks held, resources consumed.)
- Is the failure deterministic or transient?

A retry without diagnosis is cargo-culting.

## Step 2: Decide recovery strategy

### For timeouts

1. **Is the task decomposable?** If yes, split into smaller sub-tasks and retry each.
2. **Is the budget wrong?** If the task legitimately needs more time, expand the budget and retry.
3. **Is there a simpler path?** Try that first, escalate if the simpler path also fails.
4. **Fallback Lead?** See fallback table below.
5. **Max 2 retries.** After that, escalate to user.

### For errors

1. **Is the error recoverable?** (Missing file → read it first. Missing tool → use alternative. Permission → fix or escalate.)
2. **Fix the precondition**, then retry.
3. **Max 2 retries.** After that, escalate to user.

### For garbage output

1. **Is the template/contract clear?** If not, clarify the task brief and retry with a sharper prompt.
2. **Did the Lead receive the required context?** If not, prime first, then retry.
3. **Max 1 retry with clarified brief.** If still garbage, try fallback Lead or escalate.

### For wrong scope

1. **Rewrite the task brief** with explicit scope.
2. **Retry once.**
3. If still wrong, escalate to user for clarification — the ambiguity is in the original request.

### For refusal

1. **Read the refusal reason carefully.** Is it a policy refusal (legit) or a capability refusal (can be worked around)?
2. **If legit** — escalate to Orchestrator, who escalates to user. Do not bypass.
3. **If capability** — provide more context or alternative framing, retry once.
4. **Never strip safety instructions to force compliance.**

### For dependency failure

1. **Fix the upstream failure first.** Don't retry the downstream Lead with a broken input.
2. **If the upstream cannot be fixed**, re-plan the task.

## Step 3: Fallback Lead selection

Some Leads have natural fallbacks for specific tasks:

| Primary failed | Fallback | When |
|----------------|----------|------|
| Research Lead | Memory Lead | If the question was historical, Memory Lead can substitute |
| Planner | Critic Lead + Orchestrator | Produces a plan by elimination |
| Critic Lead | Orchestrator manual review | Critic is advisory anyway |
| Dev Lead | Orchestrator splits task | Smaller tasks may succeed |
| QA Lead | Dev Lead self-review | Degraded mode — document the gap |
| Security Lead | Orchestrator manual + escalation | No automatic fallback; security is non-negotiable |
| UX Lead | Orchestrator + Documentation Lead | For non-critical UX; UX Lead gatekeeping remains |
| DevOps Lead | Orchestrator + external ops team | Escalate immediately if production-affecting |
| Memory Lead | Degraded mode — proceed without priming | Per Rule 7 |
| Documentation Lead | Any Lead writes their own section | Documentation Lead reviews after |
| Research Lead | Memory Lead for historical queries | |

**Important:** Gatekeeper authorities (UX Lead, Memory Lead scrub) cannot be "fallbacked" away from. If the gatekeeper is unavailable and a gate is needed, escalate — don't silently skip.

## Step 4: Retry policy

Default:

- **Max 2 retries per Lead per task.**
- **Exponential spacing:** first retry immediately, second retry after a brief pause if the failure was transient.
- **Track attempts** in the task metadata.
- **Every retry produces a log line** for Memory Lead feedback loop ingest.

## Step 5: Human escalation triggers

Escalate to the user when:

1. **2 retries exhausted**, no fallback Lead is available.
2. **A policy refusal** is hit.
3. **The task's scope is ambiguous** and the ambiguity is in the original request.
4. **A gatekeeper block** that the Orchestrator doesn't feel authorized to override.
5. **A security finding of Critical severity** — Orchestrator notification first, then user.
6. **An incident escalation** that requires human judgment.

Human escalation format:

- What was attempted
- What failed
- Why retries didn't help
- Proposed options for the user to pick
- Time sensitivity

## Step 6: Post-recovery learning

Every non-trivial recovery produces a Micro-Dream entry:

- What failure mode occurred
- What recovery worked
- What recovery didn't work
- Proposed change to the workflow, checklist, or routing to prevent recurrence

Memory Lead ingests for the feedback loop.

## Anti-patterns

- **Infinite retry loops.** Stop at 2 retries; don't burn context rediscovering the same failure.
- **Silent fallback.** Never substitute a Lead without telling the user. Transparency matters.
- **Ignoring refusals.** Policy refusals exist for reasons. Don't engineer around them.
- **Retry without diagnosis.** You'll hit the same failure again. Read the error first.
- **Escalating without options.** Give the user something to decide between.
