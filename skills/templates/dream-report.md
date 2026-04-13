# Dream Report: [Cycle Type]

**Cycle:** Micro | Consolidation | Deep | Lucid | Retrieval
**Author:** Memory Lead
**Date:** YYYY-MM-DD
**Duration:** [minutes]
**Related workflow:** `workflows/dream-cycles.md`
**Related playbook:** `skills/playbooks/dream-cycle-execution.md`

## Scope

- **Timeframe:** [e.g., last 7 days]
- **Domains:** [all / specific list]
- **Requesting Lead:** [Orchestrator / specific Lead / scheduled]
- **Question (Lucid only):** [exact question being answered]

## Inputs

- Entries reviewed: [count]
- Stores touched: [episodic / semantic / procedural / working]
- Queries executed: [count]

## Scrubbing

- Secrets detected and removed: [count, types without values]
- PII detected and removed: [count, types without values]
- Gatekeeper rule applied: yes (Rule 3 absolute)

## Micro-Dream output

### Task context
- **Task ID:** [id]
- **Outcome:** [success / partial / failure]
- **Participating Leads:** [list]

### Lessons extracted

1. [Lesson: "When X, prefer Y because Z."]
2. [Lesson]
3. [Lesson]

### Storage
- Path: `memory/episodic/<date>/<task-id>.md`
- Tags: [list]
- Confidence: [0.0-1.0]

## Consolidation Dream output

### Clusters found
| Cluster | Entry count | Merge action | Notes |
|---------|-------------|--------------|-------|

### Duplicates merged
[list with paths]

### Conflicts flagged
[list with paths and resolution]

### Promoted to semantic
[list of entries that graduated]

### Decayed
[list of entries moved to cold storage]

### Index rebuild status
[completed / failed / deferred]

## Deep Dream output

### Patterns identified

1. **[Pattern name]** - [description] - [supporting evidence count]
2. **[Pattern name]** - [description] - [supporting evidence count]

### Hypotheses

1. **[Hypothesis]** - evidence: [supported / contradicted / unresolved]
2. **[Hypothesis]** - evidence: [supported / contradicted / unresolved]

### Insights

**Insight 1:** [Pattern + hypothesis + evidence elevated to an actionable finding]
- **Implication:** [what should change]
- **Recommended action:** [concrete]
- **Confidence:** [0.0-1.0]

### Priming recommendations

For future tasks matching [criteria], prime with [entries].

## Lucid Dream output

**Question:** [exact question]

**Answer:**
[Direct answer, not a dump. Synthesized.]

**Evidence:**
- `memory/...` — [supporting quote or reference]
- `memory/...` — [supporting quote or reference]

**Gaps:**
[What the memory cannot answer, and why.]

## Retrieval output (Memory Bundle)

| # | Title | Excerpt | Source | Confidence | Recency | Why included |
|---|-------|---------|--------|------------|---------|--------------|
| 1 | | | | | | |

(Default max 10. Ranked per `skills/playbooks/semantic-retrieval-ranking.md`.)

## Audit log

[store / retrieve / update / delete operations performed during this cycle, per Rule 6.]

## Handoff

- **To Orchestrator:** [insights / answer / bundle]
- **To specific Lead:** [tailored priming]
