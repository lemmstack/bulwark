# Priming Protocols

**Purpose:** Define how Memory Lead injects relevant context at task start. A task that starts cold rediscovers everything; a primed task starts where the team left off.

**Related:** `skills/playbooks/semantic-retrieval-ranking.md`, `workflows/feedback-loops.md`.

## What priming is

**Priming** = a context package prepared by Memory Lead and attached to a new task brief. It is not a memory dump; it is a curated, ranked, cited set of entries relevant to the task.

## When priming runs

- **On every non-trivial task**, before the task is handed to a Lead.
- **On Orchestrator request**, for exploratory queries.
- **On Lead request**, mid-task when the Lead realizes prior context would help.

Trivial tasks (single-line fixes, well-defined refactors) can skip priming.

## Priming trigger flow

```
Orchestrator receives task
        ↓
Orchestrator classifies stakes + domain
        ↓
Orchestrator requests priming from Memory Lead with query context
        ↓
Memory Lead runs retrieval (skills/playbooks/semantic-retrieval-ranking.md)
        ↓
Memory Lead returns context package
        ↓
Orchestrator attaches package to task brief
        ↓
Task is handed to executing Lead with priming attached
```

## Query context format

When the Orchestrator requests priming, the query includes:

1. **Task description** (one paragraph).
2. **Target domain(s)** (code, infra, security, UI, data, etc.).
3. **Stakes** (low/medium/high).
4. **Executing Lead(s)** — what they need to know.
5. **Explicit questions**, if any ("has this been tried before?" "what's our position on X?").
6. **Exclusions** — topics to avoid priming on.

Memory Lead has enough signal from this to rank appropriately.

## Context package format

The returned package contains:

### 1. Summary
2-5 sentences: "The team has previously [decided / encountered / built / failed at] X. Key facts: A, B, C."

### 2. Relevant entries (memory bundle)
Ranked per `skills/playbooks/semantic-retrieval-ranking.md`:

| # | Title | Excerpt | Source | Confidence | Recency | Why included |
|---|-------|---------|--------|------------|---------|--------------|

Default max 10 entries. Over 10 = query was too broad.

### 3. Prior decisions
Any ADRs or Orchestrator decisions relevant to this task.

### 4. Prior failures
Any post-mortems or failed attempts on similar work.

### 5. Open conflicts
Any known conflicts the team hasn't resolved in this area.

### 6. Gaps
What the memory cannot answer. Honest — don't pad.

### 7. Priming confidence
How confident Memory Lead is that this priming is accurate and complete.

## Ranking algorithm

Use `skills/playbooks/semantic-retrieval-ranking.md`. The default weights:

- Relevance: 35%
- Recency: 20%
- Confidence: 15%
- Specificity: 15%
- Authority: 15%

Tune per query type (fact / pattern / relationship / failure).

## Freshness limits

- **Active-domain entries** older than 30 days get a "stale" tag but are not excluded.
- **Architectural decisions** are considered fresh for years unless superseded.
- **Incidents** remain fresh indefinitely — institutional memory.
- **Research briefings** are fresh 6-12 months depending on topic volatility.

Superseded entries are always excluded from priming by default unless the requester explicitly asks for historical context.

## Secrets and PII handling

**Gatekeeper rule is absolute.** Memory Lead never primes with secrets, credentials, tokens, API keys, or PII. If any exist in stored entries (they shouldn't — scrubbing happens on ingest), they are stripped before priming.

Per `agents/08-memory-lead.md` Rule 3.

## Priming for specific Lead types

Different Leads want different priming shapes:

- **Dev Lead:** file paths, prior refactors, known pitfalls, test patterns.
- **Planner:** prior ADRs, rejected alternatives, open design questions.
- **Security Lead:** prior threat models, prior findings on the same asset, known attack patterns.
- **UX Lead:** prior design system decisions, prior a11y findings, design debt items.
- **QA Lead:** prior defects, test coverage gaps, flaky test history.
- **DevOps Lead:** prior incidents, runbooks, infrastructure decisions.
- **Research Lead:** prior briefings, avoided sources, known gaps.
- **Critic Lead:** prior post-mortems, prior assumption failures, prior steelmans.
- **Documentation Lead:** prior terminology, style precedents.

Memory Lead tailors the bundle to the executing Lead's needs.

## Failure handling

If priming fails (memory unavailable, query produces nothing, error in retrieval):

- Memory Lead returns a **null bundle** with a clear error message.
- Orchestrator proceeds without priming — per `agents/08-memory-lead.md` Rule 7 (graceful degradation).
- The failure is logged for the Memory Lead to investigate after the task.

**Never** block a task because priming failed. Priming is additive; absence is a degraded mode, not a blocker.

## Anti-patterns

- **Priming with everything.** Huge packages are ignored. Keep it ranked and bounded.
- **Priming with raw dump.** A curated summary beats raw entries every time.
- **Ignoring recency.** A two-year-old "best practice" may be obsolete.
- **No gap flagging.** "Here's what we know" is incomplete without "here's what we don't know".
- **Priming without the executing Lead in mind.** Generic priming wastes the Lead's attention budget.
