# Semantic Retrieval Ranking Playbook

**Owner:** Memory Lead (Memory Retriever sub-role).
**Purpose:** When another Lead or the Orchestrator queries memory, produce a ranked "memory bundle" of relevant entries. This playbook is the ranking procedure.

## The bundle contract

Every retrieval returns a **memory bundle**: a short, ranked, cited set of entries, not a raw dump. The bundle is sized to be useful, not exhaustive.

**Default bundle shape:**

- Top 5-10 entries maximum
- Each entry: title, 2-3 line excerpt, source path, confidence score, recency, rank rationale
- Total size: fit in one screen; if the bundle is long, the query was too broad

## Step 1: Parse the query

Extract:

- **Topic(s)** - what concepts does the query touch?
- **Intent** - is this a fact query ("what did we decide"), a pattern query ("when has this failed before"), a relationship query ("who owns this")?
- **Timeframe** - implicit or explicit ("recent" = last 30 days, "historical" = all time)
- **Requesting Lead** - their role informs what's relevant

## Step 2: Expand the query

Add synonyms, related concepts, and prior term variations. Memory entries may use different vocabulary:

- "authentication" → "auth", "login", "session", "identity"
- "outage" → "incident", "downtime", "SEV", "failure"

Do not expand so aggressively that the result set loses focus.

## Step 3: Candidate retrieval

Pull candidates from all applicable memory stores:

- **Episodic** (specific events, tasks)
- **Semantic** (general facts, domain knowledge)
- **Procedural** (how-tos, workflows)
- **Working** (current session context, if still live)

Prefer overgeneration at this stage. Ranking will prune.

## Step 4: Score each candidate

Score along five dimensions:

### 4a. Relevance (0.0 - 1.0)

Semantic similarity to the query, plus exact-match weight for named entities (component names, ADR IDs, incident IDs).

### 4b. Recency (0.0 - 1.0)

Newer entries usually matter more, but not always:

- Active-domain entries: decay fast (last 30 days matter most)
- Architectural decisions: decay slow (stable for years)
- Incidents: decay slow (institutional memory)
- Research briefings: decay moderate (6-12 months)

### 4c. Confidence (0.0 - 1.0)

Per Rule 1 (`agents/08-memory-lead.md`), every entry has a confidence score. Propagate it. Low-confidence entries can still appear but must be flagged.

### 4d. Specificity

Prefer specific over general when the query is specific. Prefer general over specific when the query is broad. Inverse match.

### 4e. Source authority

- Cited primary sources > blog posts > chat logs
- ADRs > ad-hoc notes
- Post-mortems > informal incident recaps
- Tagged and curated > unreviewed ingest

## Step 5: Combine scores

Weighted sum (default weights; tune per query type):

```
score = 0.35 * relevance
      + 0.20 * recency
      + 0.15 * confidence
      + 0.15 * specificity
      + 0.15 * authority
```

Override per intent:

- **Fact query** - higher authority weight
- **Pattern query** - higher recency weight, aggregate multiple entries
- **Relationship query** - relevance dominates, diversity matters

## Step 6: Filter

Drop entries that are:

- Below a confidence floor (default 0.4)
- Stale past their decay threshold
- Marked as superseded (and reference the superseding entry)
- Duplicates (promote the strongest)

## Step 7: Diversify

Don't return five entries all saying the same thing. Enforce topical diversity when the query permits, so the requesting Lead gets breadth plus depth.

## Step 8: Annotate

For each entry in the final bundle:

- One-sentence rationale for why it was included
- Explicit cite: `memory/episodic/2026-01-12/auth-refactor.md` or `memory/semantic/decisions/adr-0042.md`
- Confidence score
- Recency tag (new / recent / older / historical)

## Step 9: Flag gaps

If the query returned no strong results, say so:

> "No entries above confidence 0.4 match this query. Closest matches are speculative. Consider asking Research Lead for a fresh briefing."

Honest gaps are more useful than padded bundles.

## Step 10: Deliver

Use `skills/templates/dream-report.md` with a retrieval section, or inline as a memory bundle in the Orchestrator's response. The requesting Lead consumes this directly.

## Rules from Memory Lead spec

- **Rule 1:** Every entry has a confidence score - surface it.
- **Rule 2:** Currency matters - stale entries get flagged.
- **Rule 4:** Conflicts are flagged, not hidden.
- **Rule 7:** Graceful degradation - if memory is unavailable, return a clear signal, don't block.

## Common pitfalls

- **Dumping everything.** A 50-entry bundle is not a bundle, it's a database query. The Lead doesn't have time.
- **Ignoring recency.** A two-year-old decision may not apply today.
- **Silently dropping low-confidence entries.** If the best available is low-confidence, say so.
- **No diversity enforcement.** Five entries that all cite each other is one entry with fake support.
- **Treating all query types the same.** Fact / pattern / relationship queries want different ranking.
