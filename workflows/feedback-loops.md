# Feedback Loops

**Purpose:** Define how task outcomes flow back to Memory Lead and become priming context for future tasks. Without a feedback loop, every task starts from zero; with one, the team compounds experience.

**Related:** `workflows/dream-cycles.md`, `workflows/priming-protocols.md`, `skills/playbooks/dream-cycle-execution.md`.

## The loop

```
task → outcome → Micro-Dream → episodic memory
  ↘                                    ↓
    Consolidation Dream ← periodic ← cluster/dedupe
                                         ↓
                              semantic memory (promoted)
                                         ↓
                            Deep Dream (weekly/milestone)
                                         ↓
                                     insights
                                         ↓
                              priming ← next task
```

The loop runs continuously. Each task is both a consumer (priming) and producer (outcome → memory).

## Stage 1: Task outcome capture

At task close (success or failure), the owning Lead produces an **outcome summary** containing:

1. **Task ID and description.**
2. **Participating Leads.**
3. **What was attempted.**
4. **What happened.**
5. **What worked.**
6. **What didn't work.**
7. **What would be done differently next time.**

The summary is short (3-5 lines per section is plenty). It is attached to the task's artifact.

## Stage 2: Micro-Dream

Per `skills/playbooks/dream-cycle-execution.md` (Micro-Dream procedure):

- Memory Lead receives the outcome summary.
- Extracts 1-3 lessons in the "when X, prefer Y because Z" form.
- Scrubs secrets (gatekeeper rule — absolute).
- Stores in `memory/episodic/<date>/<task-id>.md` with tags and confidence.
- Returns a one-line confirmation to the Orchestrator.

## Stage 3: Consolidation

Periodically (session end, nightly, or when episodic memory exceeds size budget):

- Memory Lead runs a Consolidation Dream (`skills/playbooks/dream-cycle-execution.md`).
- Clusters by topic, merges duplicates, flags conflicts.
- Promotes stable patterns from episodic to semantic memory.
- Decays stale entries.
- Rebuilds the retrieval index so the next priming query sees the consolidated state.

## Stage 4: Deep Dream

Weekly or per-milestone:

- Memory Lead runs a Deep Dream across the timeframe.
- Identifies recurring patterns across tasks.
- Produces insights the Orchestrator can act on.
- Updates priming recommendations for future related tasks.

## Stage 5: Priming

On the next task, see `workflows/priming-protocols.md`. Insights from the feedback loop become context attached to new task briefs.

## Success signals

The feedback loop is working when:

- **Lessons recur in priming.** A new task on the same topic starts with relevant prior context.
- **Repeated mistakes drop.** The same failure mode doesn't recur three times.
- **Deep Dream insights drive changes.** New ADRs, updated checklists, adjusted routing.
- **Memory stays bounded.** Consolidation keeps episodic memory from growing forever.

## Failure signals

The loop is broken when:

- **Priming returns nothing relevant.** Memory is accumulating but not indexed well, or feedback isn't flowing in.
- **The same mistakes recur.** Lessons exist but aren't being primed into new work.
- **Dream reports are generic.** "We should test more" — too abstract to act on.
- **Memory unbounded growth.** Consolidation isn't running.

Fix by inspecting the stage that's broken — the loop is concrete enough to diagnose.

## Rules

1. **Every task closes with an outcome summary.** No exceptions, even for successes.
2. **Scrubbing is absolute.** Gatekeeper rule applies at every stage.
3. **Failures are not hidden.** A task that failed produces *better* lessons than one that succeeded by luck.
4. **Dream cycles don't block active work** (`agents/08-memory-lead.md` Rule 5).
5. **Conflicts are flagged, not resolved by consolidation.** The Consolidation Dream records conflicts; real resolution goes through `workflows/conflict-resolution.md`.

## Interaction with Critic Lead

The Critic Lead can trigger a Lucid Dream at any time asking "what do we think we know that we might be wrong about?" The Deep Dream pattern analysis is a natural input to Critic Lead assumption challenging (`skills/playbooks/assumption-challenging.md`).

## Anti-patterns

- **Recording only successes.** Survivorship bias; the team learns nothing.
- **Lessons without action.** If a lesson doesn't change a checklist, workflow, or priming, it doesn't matter.
- **Treating memory as an archive.** Memory is the team's working intelligence, not a graveyard. If it's not being primed into tasks, it's not working.
- **Dreaming during crises.** Defer non-critical dream cycles during active incidents.
