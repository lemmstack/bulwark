# Task Lifecycle

How a unit of work flows through the Bulwark team from intake to completion.

## Phases

```
[Intake] ──▶ [Priming] ──▶ [Planning] ──▶ [Execution] ──▶ [Review] ──▶ [Archive]
     │             │             │               │              │             │
     ▼             ▼             ▼               ▼              ▼             ▼
 Orchestrator  Memory Lead   Planner +      Dev/DevOps/     QA + Security + Memory Lead
                                Research     UX Leads        Critic
```

## 1. Intake

**Owner**: Orchestrator

- Accept the incoming request (user, upstream system, or scheduled job).
- Clarify scope and acceptance criteria with the requester if needed.
- Classify urgency and blast radius.
- Create a task record with a unique ID.

**Output**: Task specification with goal, scope, and constraints.

## 2. Priming

**Owner**: Memory Lead (Memory Retriever sub-agent)

- Orchestrator asks Memory Lead to prime context for the task.
- Memory Retriever surfaces:
  - Prior similar tasks (episodic memory).
  - Relevant patterns and anti-patterns (procedural memory).
  - Domain knowledge (semantic memory).
  - Past critiques, security findings, and lessons learned.
- Output is a "memory bundle" attached to the task.

**Output**: Memory bundle - curated history relevant to the task.

## 3. Planning

**Owner**: Planner (with Research Lead and Critic Lead)

- Planner produces a design or implementation plan.
- Research Lead fills in unknowns with targeted research.
- For high-stakes decisions, the Orchestrator auto-engages the Critic/Adversary Lead for a devil's advocate pass.
- Security Lead produces threat models if the scope is security-sensitive.
- UX Lead is consulted if the scope touches user-facing surfaces.
- Planner revises the plan based on critique and feedback.
- Orchestrator approves the final plan (or loops back).

**Output**: Approved plan with trade-offs, alternatives considered, and rationale (ADR if significant).

## 4. Execution

**Owner**: Dev Lead, DevOps Lead, Documentation Lead, or UX Lead (depending on task)

- Relevant Leads execute within the scope of the approved plan.
- Dev Lead writes code; DevOps Lead handles infra/deploy; Documentation Lead writes docs; UX Lead produces designs.
- Security Lead scans artifacts as they are produced (continuous + event-triggered).
- Deviations from plan are raised with the Orchestrator, not silently made.

**Output**: Working artifacts (code, infra changes, docs, designs).

## 5. Review

**Owner**: QA Lead (with Security Lead, UX Lead, Critic Lead)

- QA Lead runs tests and reports results.
- Security Lead reviews final findings and runs a Quick Probe red team pass if applicable.
- UX Lead signs off on user-facing changes (gatekeeper role).
- Critic/Adversary Lead performs a final pre-mortem on high-stakes changes.
- Memory Lead coordinates with Security Lead to block any accidental secrets from persisted outputs.
- Orchestrator makes the final go/no-go call based on all findings.

**Output**: Reviewed artifacts, sign-offs, exception log (if any overrides were used).

## 6. Archive

**Owner**: Memory Lead (Learning Extractor + Knowledge Curator sub-agents)

- Learning Extractor runs a **Micro-Dream**: extract lessons from the task outcome.
- Knowledge Curator classifies and stores results in the appropriate memory types (episodic always, semantic/procedural if the task generalizes).
- Retrospective summary generated for non-trivial tasks.
- Working memory for the task is cleared.

**Output**: Task archived, knowledge base updated, lessons available for future task priming.

## Cross-Cutting Concerns

- **Auditability** - Every phase transition is logged with timestamp, agent, and summary.
- **Graceful degradation** - If a Lead is unavailable at a given phase, the Orchestrator either reroutes (if possible) or explicitly flags the gap in the final output.
- **No phase skipping** - Intake, Priming, Review, and Archive are mandatory. Planning and Execution may be collapsed for trivial tasks but cannot be skipped entirely.
- **Parallelism** - Execution can branch across multiple Leads in parallel; Review consolidates.

## Example: Simple Feature Task

```
Intake:      User asks for "Add a 'Copy link' button to the article page"
Priming:     Memory Lead surfaces: past button patterns, a11y rules, design tokens
Planning:    Planner drafts design; UX Lead provides component spec; Critic skipped (low-stakes)
Execution:   Dev Lead implements; UX Lead reviews design fidelity in PR
Review:      QA runs unit + a11y tests; UX Lead signs off; Security scans; all green
Archive:     Memory Lead logs: pattern "share-button-v2", outcome success
```

## Example: High-Stakes Task

```
Intake:      User asks "Migrate auth from session cookies to OIDC"
Priming:     Memory Lead surfaces: past auth decisions, prior incidents, pattern library
Planning:    Planner + Research Lead + Security Lead produce migration plan
             Critic Lead runs assumption-challenging + pre-mortem passes
             Two alternative approaches steelmanned before chosen path
             ADR written
Execution:   Dev Lead implements in feature-flagged rollout; DevOps Lead sets up canary
             Security Lead runs continuous scans; Documentation Lead writes migration guide
Review:      QA runs full suite + purple team exercise with Security Lead
             Critic Lead runs final pre-mortem on rollout plan
             Orchestrator makes go/no-go on canary and full rollout
Archive:     Memory Lead logs: decision rationale, rollout outcome, any incidents
             Deep Dream scheduled to extract longer-term patterns
```
