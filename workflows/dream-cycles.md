# Dream Cycles

The signature capability of the Memory Lead. Dream cycles are background processing runs that consolidate, synthesize, and extract insights from the team's knowledge base. They are what make Bulwark self-improving over time.

## Principles

1. **Never block active work** - Dreams run during idle periods or on schedule, never while the team is executing a task that needs the Memory Lead's full attention.
2. **Structured output** - Every dream produces a "dream report" that goes back into the knowledge base.
3. **Decay is intentional** - Recent memories stay vivid; older memories consolidate into general principles or fade.
4. **Auditable** - Dream cycle runs and outputs are logged.

## Modes

There are **four** dream modes, each with distinct triggers, durations, and outputs.

### 1. Micro-Dream

**Trigger**: After each task completes
**Duration**: Quick (seconds)
**Owner**: Learning Extractor

**Process**:
1. Read the completed task's working memory and artifacts.
2. Extract "what worked" and "what didn't."
3. Generate a task summary and lessons-learned list.
4. Hand off to the Knowledge Curator for storage in episodic memory.
5. If the task produced a reusable pattern, flag it for review by Consolidation Dream.

**Output**: Task summary + lessons learned, stored in episodic memory.

### 2. Consolidation Dream

**Trigger**: Every N tasks (configurable) or on schedule (e.g. every 6 hours)
**Duration**: Medium (minutes)
**Owner**: Dream Processor + Knowledge Curator

**Process**:
1. Scan recent episodic memories since last consolidation.
2. Merge fragmented knowledge entries on the same topic.
3. Update semantic memory with generalizations that now have enough evidence.
4. Update procedural memory with refined step-by-step processes.
5. Rebuild relevant indexes and cross-references.
6. Apply decay curves to older episodic memories.
7. Produce a consolidation report.

**Output**: Merged knowledge entries, updated indexes, decay applied, consolidation report.

### 3. Deep Dream

**Trigger**: Explicit (Orchestrator-triggered) or weekly schedule
**Duration**: Long (thorough - may take extended processing)
**Owner**: Dream Processor (all sub-agents participate)

**Process**:
1. Full scan across all memory types since last Deep Dream.
2. **Pattern analysis** - Find recurring patterns across tasks, bugs, decisions, incidents.
3. **Insight generation** - Generate novel connections between disparate knowledge areas (e.g., "the auth pattern from Project A could solve the permission issue in Project B").
4. **Predictive analysis** - Based on historical patterns, anticipate likely challenges for upcoming work.
5. **Anomaly detection** - Flag unusual outcomes for Critic Lead review.
6. **Skill profile updates** - Refresh per-agent skill profiles based on observed performance.
7. **Knowledge gap detection** - Identify areas where the team repeatedly struggles.
8. Produce a Deep Dream report with pattern findings, insights, and predictions.

**Output**: Pattern reports, insight documents, predictions, updated skill profiles, gap list.

### 4. Lucid Dream

**Trigger**: On-demand by the Orchestrator
**Duration**: Variable (scoped to request)
**Owner**: Dream Processor (targeted)

**Process**:
1. Orchestrator provides a specific query or domain to analyze.
   - E.g., "Analyze all deployment incidents in the last 30 days."
   - E.g., "Surface every pattern related to authentication."
2. Dream Processor runs a focused analysis on that domain only.
3. Produces a targeted report back to the Orchestrator.

**Output**: Targeted analysis report for the requested domain.

## Scheduling

| Mode | When |
|------|------|
| Micro-Dream | Immediately after each task completion |
| Consolidation | Every N tasks OR every 6 hours (whichever first), during idle |
| Deep Dream | Weekly (Sunday night default) OR on explicit trigger |
| Lucid Dream | On-demand, whenever the Orchestrator requests |

## Interaction with Other Agents

- **Orchestrator** can trigger Lucid Dreams and Deep Dreams manually.
- **All Leads** consume dream reports as part of their normal priming and context gathering.
- **Critic Lead** uses Deep Dream anomaly flags as input for its critiques.
- **Security Lead** feeds historical incidents into Deep Dream for pattern analysis.

## Rules

1. **No secrets in dream reports** - Secret Guardian rule applies to dream outputs just like any other memory.
2. **Dreams do not make decisions** - Dream reports are advisory input; decisions still flow through the Orchestrator.
3. **Auditable** - Every dream run is logged with start/end time, mode, and output hash.
4. **Reversible** - Consolidation that removes detail keeps a backup of the original episodic memories for a configurable retention window, in case the consolidation was wrong.
5. **Interruptible** - A long-running Deep Dream can be paused if the team needs Memory Lead's attention urgently.
