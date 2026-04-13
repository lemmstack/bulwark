# Dream Cycle Execution Playbook

**Owner:** Memory Lead.
**Purpose:** Step-by-step procedures for each of the four dream cycle modes. The canonical spec is in `workflows/dream-cycles.md`; this playbook is the operational how-to.

## Dream cycle inventory

| Mode | Trigger | Duration | Output |
|------|---------|----------|--------|
| Micro-Dream | After each task completes | Short | Lesson extracted to episodic memory |
| Consolidation Dream | Periodic (end-of-session or scheduled) | Medium | Reorganized memory index, merged duplicates |
| Deep Dream | Periodic (weekly/milestone) | Long | Pattern analysis, insights, cross-task synthesis |
| Lucid Dream | On-demand by Orchestrator | Variable | Targeted analysis on a specified question |

## Micro-Dream procedure

Run immediately after any task completes.

1. **Capture the task outcome.** Scope, goal, approach, what worked, what didn't.
2. **Extract 1-3 lessons.** Each lesson is one sentence: "When X, prefer Y because Z."
3. **Attach provenance.** Task ID, participating Leads, timestamp, confidence.
4. **Scrub secrets.** Apply the gatekeeper rule — no credentials, tokens, PII (`agents/08-memory-lead.md` Rule 3). If any appears, strip and log the scrub.
5. **Store in episodic memory.** `memory/episodic/<date>/<task-id>.md`.
6. **Update indexes.** Tag with domain, involved Leads, outcome tier (success / partial / failure).
7. **Report to Orchestrator.** One-line confirmation: lesson count, storage path.

Use `skills/templates/dream-report.md` for the written report.

## Consolidation Dream procedure

Run at session end, or on a schedule (e.g., nightly), or when episodic memory grows past the size budget.

1. **Inventory recent episodic entries.** Since last consolidation.
2. **Cluster by topic.** Group entries that concern the same domain, pattern, or component.
3. **Detect duplicates.** Same lesson extracted multiple times → merge, preserve all source references, increase confidence.
4. **Detect conflicts.** Contradictory lessons → flag; default "newest wins" per Rule 4, note the override.
5. **Promote stable patterns.** Recurring patterns graduate from episodic to semantic memory (permanent, versioned).
6. **Decay stale entries.** Entries past the decay threshold move to cold storage or are summarized.
7. **Rebuild the index.** Update the retrieval index so the next priming query sees the consolidated state.
8. **Write the report.** Use `skills/templates/dream-report.md` with a "Consolidation" section.
9. **Audit.** Log every store, merge, move, and delete. Per Rule 6.

## Deep Dream procedure

Run weekly or per-milestone. More expensive, more valuable.

1. **Scope the dream.** Which timeframe, which domain, which questions? Default: last week, all domains, "what patterns emerged, what are we learning, what are we missing?"
2. **Query episodic + semantic memory.** Pull everything in scope.
3. **Run pattern analysis across domains.** Not just within a single task - across tasks. Example patterns:
   - Recurring failure modes
   - Recurring win conditions
   - Gaps between planned and actual
   - Drift in team decisions (are we contradicting prior ADRs?)
   - Leading indicators of success or failure
4. **Generate hypotheses.** Each pattern produces at least one hypothesis. "When Planner skips pre-ADR checklist item 10 (memory query), decisions get relitigated within 2 weeks."
5. **Correlate with outcomes.** Which hypotheses are supported, which contradicted, which unresolved?
6. **Produce insights.** An insight is a pattern + hypothesis + evidence that rises above a single incident. Insights are the Deep Dream's product.
7. **Prime future tasks.** Each insight should inform how the Memory Lead primes future related tasks.
8. **Write the Deep Dream report.** Use `skills/templates/dream-report.md`. Include patterns, hypotheses, insights, and priming recommendations.
9. **Deliver to Orchestrator.** The Orchestrator acts on the insights (changes to process, new ADRs, adjustments to checklists).

## Lucid Dream procedure

On-demand, targeted. Called when the Orchestrator or another Lead asks a specific question of memory that standard retrieval can't answer.

1. **Clarify the question.** If the question is ambiguous, ask one clarifying question and wait.
2. **Scope the search.** Timeframe, domains, entry types.
3. **Fetch aggressively.** Broader than normal retrieval; this is an investigation.
4. **Synthesize.** Not "here are the entries" but "here's what the entries collectively say about your question".
5. **Cite evidence.** Every claim in the synthesis links back to specific entries.
6. **Flag gaps.** "The answer is unclear because..." is a valid outcome. Don't fabricate.
7. **Write the report.** Use `skills/templates/dream-report.md` with a "Lucid" section. Short and directly answers the question.
8. **Deliver to the requester.** The requester decides what to do with the answer.

## Discipline rules

Every dream cycle obeys these rules (`agents/08-memory-lead.md`):

- **Rule 5:** Dream cycles do not interfere with active work. If a dream cycle would block a task, defer the cycle.
- **Rule 6:** All operations are audited.
- **Rule 8:** Bounded growth - old episodic memories consolidate into semantic knowledge, not infinite accumulation.
- **Secret gatekeeping:** Rule 3 is absolute. Scrub on ingest, scrub on consolidation, scrub on deep dream pattern analysis.

## Common pitfalls

- **Too-generic lessons.** "We should have tested more" is useless. "Integration tests for authenticated endpoints must cover the expired-token path" is actionable.
- **Skipping audit logging.** Dreams without audit trails are unverifiable.
- **Confusing Micro-Dream with Deep Dream.** Micro is reactive, per-task. Deep is proactive, cross-task. Don't conflate.
- **Ignoring conflicts.** Silent "newest wins" hides real disagreement. Flag conflicts.
- **Letting dreams block work.** If the team needs memory during a dream, serve the team.
