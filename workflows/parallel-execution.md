# Parallel Execution

**Purpose:** When multiple Leads work concurrently on the same task or a tightly-coupled set of tasks, this document defines artifact namespacing, write-lock protocol, merge order, and conflict avoidance.

## Principle

**Parallelism is for speed, not chaos.** Use it when work is genuinely independent or when the Orchestrator explicitly sequences it with clear handoff points.

## When to parallelize

Good candidates:

- **Research + Planner**: Research Lead gathers prior art while Planner drafts the approach.
- **Planner + Critic Lead**: Planner produces v1; Critic Lead critiques in parallel.
- **Security Lead + UX Lead**: Independent review of the same design from different angles.
- **Dev Lead + Documentation Lead**: Dev writes code while Documentation updates user docs.
- **QA Lead + Security Lead**: Parallel test suite and scan runs.

Bad candidates:

- **Any pair where one's output is the other's input.** Sequence these, don't parallelize.
- **Any pair that will modify the same artifact.** Use sequencing or namespacing.
- **Any task where coordination cost > parallelism benefit.**

## Artifact namespacing

When two or more Leads produce artifacts in the same task, each artifact has a unique name. Convention:

```
<task-id>/<lead-name>/<artifact-type>.md
```

Example:
- `task-420/planner/implementation-plan.md`
- `task-420/critic/critique-report.md`
- `task-420/security/threat-model.md`

This prevents accidental overwrite and makes the task's paper trail obvious.

## Write-lock protocol

When multiple Leads may write to the **same** file (rare, but possible for shared documents like a common ADR draft):

1. **Lock** the file by creating a sibling `<file>.lock` containing the Lead name and timestamp. Claude Code subagents don't natively support locks — this is a convention, not an enforced mechanism.
2. **Write** the change.
3. **Release** the lock by deleting the `.lock` file.
4. **If a lock already exists**, the would-be writer waits or takes a different file.

For most work, the safer pattern is: **each Lead writes its own namespaced artifact**, and the Orchestrator merges. This avoids the write-lock question entirely.

## Merge order

When the Orchestrator synthesizes outputs from parallel Leads:

1. **Research Lead output first** (context for everything else).
2. **Memory priming next** (historical context).
3. **Planner output** (the proposal being evaluated).
4. **Critic Lead output** (critique of the proposal).
5. **Security Lead output** (orthogonal check).
6. **UX Lead output** (gatekeeper on user-facing aspects).
7. **Dev / QA / DevOps output** (execution reports).
8. **Documentation Lead output** (formalization).

The merge order is not strict — use as a default and adjust per task. The Orchestrator decides final ordering.

See `workflows/output-synthesis.md` for how the merge itself happens.

## Conflict avoidance

Conflicts between parallel Leads usually stem from:

1. **Shared assumption that turned out to be wrong.** Detected at merge time; resolve per `workflows/conflict-resolution.md`.
2. **Independent discoveries of incompatible facts.** Same resolution.
3. **Different interpretations of the task scope.** The Orchestrator rewrites the brief and resumes.
4. **Race condition on shared artifact.** Fix namespacing.

Build these checks into the Orchestrator's merge step:

- Are the parallel outputs consistent with each other on facts?
- Are the parallel outputs consistent on terminology?
- Are the parallel outputs consistent on scope?

When inconsistent, resolve before synthesizing.

## Parallelism limits

- **Never** parallelize gatekeeper checks with the work they gate. UX Lead approval is a gate, not a parallel workstream.
- **Never** parallelize conflict resolution. That's sequential by definition.
- **Rarely** parallelize more than three Leads at once — coordination cost climbs.
- **Never** run parallel Leads without Orchestrator awareness. The Orchestrator is the coordinator; it must know what's running.

## Observability

When running parallel Leads, the Orchestrator tracks:

- Start time per Lead
- Expected return time per Lead
- Actual return or timeout per Lead
- Any escalation raised during the parallel window

If a parallel Lead doesn't return within budget, see `workflows/retry-and-recovery.md`.

## Example: parallel design review

A user asks for a new payment flow. The Orchestrator routes:

1. **Sequential**: Research Lead → Memory priming → Planner v1.
2. **Parallel on Planner v1**: Critic Lead, Security Lead (threat model), UX Lead (design review).
3. **Synthesis**: Orchestrator merges the three parallel outputs into a single report.
4. **Sequential from synthesis**: Planner v2 → Dev Lead → QA Lead → DevOps Lead.

Parallelism saves time in step 2 without breaking the critical path.

## Anti-patterns

- **Parallelizing dependent work.** Wastes effort when the upstream result forces the downstream Lead to redo work.
- **Silent parallelism.** The Orchestrator spawns Leads and forgets. Track every outstanding invocation.
- **No merge step.** Parallel outputs need to become one synthesized answer (`workflows/output-synthesis.md`).
- **Ignoring conflicts at merge time.** Don't paper over them — flag and resolve.
