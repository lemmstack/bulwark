# Root Cause Analysis Playbook

**Owners:** QA Lead, DevOps Lead.
**Purpose:** Move past the symptom and trigger to identify underlying causes. Use 5-whys for simple cases, fishbone (Ishikawa) for multi-factor cases.

**Incidents rarely have one root cause.** The goal is "contributing causes" - a set of factors that together produced the failure. Fixing only the trigger leaves the underlying system fragile.

## When to use which

- **5-whys:** Single causal chain, clear timeline, one team affected.
- **Fishbone:** Multi-factor failure, unclear causal chain, cross-team implications.

Use both if in doubt. They complement each other.

## 5-Whys procedure

### Step 1: State the problem

One sentence. Observable, specific, timestamped.

> "At 14:32 UTC on 2026-03-18, the checkout service returned 500 on 42% of requests for 11 minutes."

### Step 2: Ask why, five times

Each answer becomes the input for the next "why". Don't stop at the first plausible answer.

**Problem:** Checkout returned 500s.
**Why 1:** Because the payment-service client was throwing `ConnectionResetError`.
**Why 2:** Because the connection pool to payment-service was exhausted.
**Why 3:** Because payment-service was slow to respond to health checks.
**Why 4:** Because payment-service was garbage-collecting for long periods.
**Why 5:** Because a recent change quadrupled the object allocation rate without adjusting heap size.

### Step 3: Test the chain

Work backwards. For each "why" answer, ask: "If this weren't true, would the next link still happen?"

If breaking any link would have prevented the failure, you have a candidate cause. You may find multiple.

### Step 4: Look *past* the fifth why

The fifth answer is usually the closest root. But ask once more:

- Why didn't our tests catch this?
- Why didn't our monitoring catch this earlier?
- Why was the change merged without heap sizing review?

These "meta-causes" are the system-level issues. These are where the real fixes live.

## Fishbone (Ishikawa) procedure

### Step 1: State the effect (problem)

Same as 5-whys step 1 - one sentence, observable, specific.

### Step 2: Draw the spine

Place the effect at the right end of a horizontal arrow. Draw ribs branching off for each category:

- **People** (humans, skills, communication, fatigue)
- **Process** (procedures, policies, workflow, reviews)
- **Tools** (software, hardware, monitoring, testing infrastructure)
- **Materials** (inputs, data, dependencies, upstream services)
- **Environment** (runtime environment, load, traffic shape, region)
- **Measurement** (what we observe vs reality, blind spots)

Adjust categories to context. These six cover most software failures.

### Step 3: Brainstorm causes per rib

For each rib, ask: "What factors in this category contributed to the effect?"

Generate freely first. Don't judge contributions yet.

### Step 4: Add sub-bones

For each factor, ask "why" (once or twice). Sub-bones refine the contribution.

### Step 5: Identify top contributors

Across all ribs, circle the 3-5 factors most likely to have caused or enabled the failure. These are the candidates to address.

### Step 6: Trace interactions

Some factors compound. A slow GC + an undersized connection pool + no circuit breaker = outage. None alone would have caused it. Document interactions.

## Step 7: Write the root cause section

Use `skills/templates/post-mortem.md`. The root cause section must include:

- The problem statement
- The causal chain(s) - 5-whys or fishbone
- Identified contributing causes (plural - almost never just one)
- Why the system allowed this combination to fail (systemic factors)
- Proposed fixes per contributing cause, each with an owner

## Step 8: Validate with the Critic Lead

Ask the Critic Lead to challenge the analysis:

- Is the causal chain complete, or did we stop at a convenient answer?
- Are there contributing causes we're uncomfortable naming (management, prioritization, under-investment)?
- Are the proposed fixes targeting causes or symptoms?

## Common pitfalls

- **Stopping at the trigger.** "The bad code was merged" is a trigger. Why was the review insufficient? Why did tests not catch it?
- **Blaming individuals.** Systemic failures enable individual mistakes. Focus on the system (`config/team-rules.md` blameless post-mortem rule).
- **Fixing only one cause.** The failure was multi-factor. Single fixes leave the system fragile.
- **No validation.** Unverified analysis is speculation. Trace through logs, metrics, and chat transcripts.
- **Treating "human error" as root cause.** "Human error" is a symptom. Root causes are the gaps that let human error become incident.
