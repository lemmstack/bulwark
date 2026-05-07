# Bulwark

A fully implemented AI agent team built for Claude Code. Bulwark wires one **Orchestrator** session to 10 specialized **Lead** subagents, each owning a distinct domain of the software development lifecycle.

## Team Composition

| # | Agent | Domain |
|---|-------|--------|
| 1 | **Orchestrator** | Central coordinator, task routing, workflow management |
| 2 | **Research Lead** | Information gathering, analysis, web research |
| 3 | **Planner** | Architecture design, implementation planning |
| 4 | **Dev Lead** | Code generation, implementation, code review |
| 5 | **DevOps Lead** | CI/CD, deployment, infrastructure management |
| 6 | **QA Lead** | Testing, quality assurance, validation |
| 7 | **Documentation Lead** | Technical docs, guides, diagram generation |
| 8 | **Memory Lead** | Dreams, learning, knowledge persistence, team memory |
| 9 | **Security Lead** | Threat modeling, vulnerability scanning, compliance |
| 10 | **Critic/Adversary Lead** | Debates decisions, challenges assumptions, devil's advocate |
| 11 | **UX Lead** | UI/visual design, design systems, accessibility |

All Leads report to the Orchestrator. The Orchestrator is the only agent that routes tasks and makes cross-domain tradeoffs.

## Installation

Run `install.sh` from the repo root to symlink the Bulwark agents into `~/.claude/agents/`, making them available in any Claude Code session:

```bash
./install.sh
```

Pass `--dry-run` (or `-n`) to preview what would be linked without making any filesystem changes:

```bash
./install.sh --dry-run
```

Dry-run output is prefixed with `[dry-run]` so it is unambiguous. No directories are created and no symlinks are written. Re-run without the flag to apply.

## How It Works

1. Open Claude Code with this repository as the working directory.
2. `CLAUDE.md` is automatically loaded by Claude Code and primes the main session to act as the Orchestrator.
3. The Orchestrator dispatches work to Leads via the Claude Code `Agent` tool.
4. Each Lead lives in `.claude/agents/` — Claude Code wires these as named subagents at startup.
5. Leads consult `skills/` (checklists, playbooks, templates) and `workflows/` (inter-agent protocols) during their work.
6. The Orchestrator synthesizes Lead outputs into a single response.

The main session never writes code or docs directly. It decomposes, routes, and synthesizes. The Leads do the domain work.

To iterate on the team — tighten a prompt, add a playbook, adjust a routing rule — see `ITERATION.md`.

## Repository Layout

```
bulwark/
├── CLAUDE.md                    # Primes the main Claude Code session as Orchestrator
├── ITERATION.md                 # How to iterate and improve the team over time
├── README.md                    # This file
├── agents/                      # Canonical, human-readable per-agent specifications
│   ├── 00-team-overview.md      # Team composition, authority matrix, interaction map
│   ├── 01-orchestrator.md
│   ├── 02-research-lead.md
│   ├── 03-planner.md
│   ├── 04-dev-lead.md
│   ├── 05-devops-lead.md
│   ├── 06-qa-lead.md
│   ├── 07-documentation-lead.md
│   ├── 08-memory-lead.md
│   ├── 09-security-lead.md
│   ├── 10-critic-lead.md
│   └── 11-ux-lead.md
├── config/
│   ├── mcp-servers.md           # MCP server allocations per agent
│   └── team-rules.md            # Cross-team rules and conventions
├── workflows/                   # Inter-agent protocol specifications
│   ├── task-lifecycle.md        # How a task flows through the team
│   ├── conflict-resolution.md   # Evidence rubric when Leads disagree
│   ├── dream-cycles.md          # Memory Lead dream cycle specs
│   ├── escalation-paths.md      # Blockers and gatekeeper overrides
│   ├── feedback-loops.md        # How outcomes become future priming context
│   ├── handoff-protocols.md     # Per-Lead-pair artifact contracts
│   ├── output-synthesis.md      # How the Orchestrator combines Lead outputs
│   ├── parallel-execution.md    # Concurrent Lead execution and merge order
│   ├── priming-protocols.md     # Memory Lead priming for new tasks
│   ├── red-team-cycles.md       # Security Lead red team simulation specs
│   └── retry-and-recovery.md    # Failure modes and fallback Leads
├── skills/                      # Reusable skill artifacts for Leads
│   ├── README.md                # Skills library index and governance
│   ├── checklists/              # 7 gating checklists (pre-merge, pre-deploy, etc.)
│   ├── playbooks/               # 14 reference playbooks (STRIDE, WCAG, pre-mortem, etc.)
│   └── templates/               # 13 output templates (ADR, threat model, test report, etc.)
└── .claude/
    └── agents/                  # Claude Code runtime subagent definitions (11 agents)
        ├── router.md            # Dispatch advisor for complex or ambiguous requests
        ├── research-lead.md
        ├── planner.md
        ├── dev-lead.md
        ├── devops-lead.md
        ├── qa-lead.md
        ├── documentation-lead.md
        ├── memory-lead.md
        ├── security-lead.md
        ├── critic-lead.md
        └── ux-lead.md
```

The `agents/` directory contains the canonical specs — the authoritative descriptions of each Lead's role, responsibilities, and rules. The `.claude/agents/` directory contains the runtime surface — the system prompts Claude Code loads when it instantiates subagents. Both stay in sync; `agents/` is the source of truth.

## Design Principles

1. **Single point of coordination** - The Orchestrator is the only cross-domain router; Leads do not delegate across each other without it.
2. **Clear ownership** - Every domain has exactly one Lead. Overlaps are resolved by the Orchestrator.
3. **Advisory by default** - Most Leads are advisory; gatekeeping authority is explicit and rare (UX Lead on user-facing changes, Memory Lead's secret-scrubbing rule).
4. **MCP-first tooling** - Capabilities are described via MCP servers, not bespoke integrations.
5. **Memory as a first-class team member** - The Memory Lead's dream cycles make the team self-improving over time.
6. **Loyal opposition** - The Critic/Adversary Lead exists specifically to prevent groupthink.

## Status

Bulwark is fully implemented and operational. Start Claude Code in this directory and the team is live.

The system is designed for continuous iteration. See `ITERATION.md` for the tweak loop, commit conventions, and guidance on running periodic Deep Dreams with the Memory Lead to extract improvement patterns from accumulated usage.
