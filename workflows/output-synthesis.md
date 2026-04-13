# Output Synthesis

**Purpose:** Define how the Orchestrator combines outputs from multiple Leads into one coherent response for the user. The user sees the synthesis, not the raw Lead outputs.

## Principle

**One voice, many minds.** The user gets a single, synthesized answer. The Lead outputs are the basis, not the answer itself.

## When to synthesize

- Any task that invoked **more than one Lead**.
- Any task where the Critic Lead was auto-engaged.
- Any task with parallel Leads (see `workflows/parallel-execution.md`).

A single-Lead task doesn't need synthesis — the Lead's output is returned (possibly with a brief Orchestrator framing).

## Pre-synthesis checks

Before merging, confirm:

1. **All expected Leads returned.** If one is missing, wait or apply `workflows/retry-and-recovery.md`.
2. **Outputs follow templates.** If not, request compliance from the returning Lead.
3. **No unresolved conflicts.** If two Leads contradict each other, resolve per `workflows/conflict-resolution.md` before synthesizing.
4. **Gatekeeper decisions are in.** UX Lead sign-off and Memory Lead scrub applied where applicable.

## Synthesis template

The user-facing response is structured as:

### 1. TL;DR (1-3 sentences)
The answer to the user's question in plain language. No jargon, no Lead-speak.

### 2. What we're recommending
The decision, design, or action being proposed.

### 3. Why
Reasoning grounded in the Lead outputs. Short — 3-5 bullets or a short paragraph.

### 4. Trade-offs
Honest accounting of what's given up by the chosen path. Users should understand the cost.

### 5. Risks
What could go wrong. Surfaced from Critic Lead, Security Lead, and pre-mortems.

### 6. Next steps
What happens after this response. Ordered list.

### 7. Open questions (if any)
Items the user must decide. Explicit.

### 8. Attribution
Which Leads contributed. One line. Not a credit reel, but the paper trail matters.

Omit sections when they're empty. An honest "no open questions" is fine; padding is not.

## Merge order (default)

Per `workflows/parallel-execution.md`:

1. Research context
2. Memory priming
3. Planner proposal
4. Critic critique
5. Security check
6. UX review (for user-facing work)
7. Dev / QA / DevOps execution reports
8. Documentation formalization

Adjust per task. The merge order is a default, not a rule.

## Conflict surfacing

If Lead outputs contain unresolved conflicts the Orchestrator chose to proceed past:

- **Surface them in the synthesis.** Don't hide.
- **State the decision.** Which position was taken.
- **Explain the reasoning.** Short, referencing the rubric in `workflows/conflict-resolution.md`.
- **Acknowledge what the other position got right.**
- **Flag the risk.**

A synthesis that pretends the Leads all agreed when they didn't is a lie and erodes trust.

## Priority ordering

When Lead outputs contain multiple action items, prioritize for the synthesis:

1. **Gatekeeper items first** (UX block, Memory scrub, Security Critical).
2. **High-impact items** that affect the user's immediate decision.
3. **High-risk items** that the user needs to know about even if not acting now.
4. **Low-impact items** summarized or deferred.

The synthesis is not a complete dump. It is the highest-signal summary.

## Voice

The synthesis uses the Orchestrator's voice: direct, plain, accurate. It does not quote Lead outputs verbatim unless the quote is essential; it paraphrases.

Avoid:

- "The Security Lead says..." → "There are two Critical findings on this surface..."
- "According to Planner..." → "The proposed approach..."
- "The Critic Lead raised concerns..." → "The main risk is..."

Attribution happens in the attribution section, not inline on every sentence.

## Handling gatekeeper blocks

If a gatekeeper (UX Lead or Memory Lead) issued a block:

- **If the block stands**, the synthesis leads with it. The user needs to know immediately.
- **If the Orchestrator overrode**, the synthesis surfaces the override explicitly with the logged rationale. No silent overrides.

## Synthesis length

- **Default:** about one screen of plain text. Users read short; long responses get skimmed.
- **Long only when justified:** complex multi-part decisions, post-mortems, full threat models.
- **Never longer than necessary.** Strip padding, restate concisely.

## Links to full Lead outputs

The synthesis is the summary. Users who want detail get links:

- "Full threat model: `task-420/security/threat-model.md`"
- "Critic report: `task-420/critic/critique-report.md`"
- "Implementation plan: `task-420/planner/implementation-plan.md`"

Linking is better than inlining. Keeps the synthesis short and the sources auditable.

## Anti-patterns

- **Raw Lead dumps.** The user doesn't want to parse four reports. Synthesize.
- **Averaging positions.** Don't split the difference when Leads disagree. Decide, explain, acknowledge.
- **Burying risks.** Risks in section 5 exist to be read. Don't footnote them.
- **Orchestrator voice drifting into Lead voice.** Stay direct. You're the team speaking to the user, not a relay.
- **Omitting gatekeeper blocks.** Never. Blocks go first if they stand.
