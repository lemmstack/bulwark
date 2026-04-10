# Bulwark

A custom AI agent team system designed around a central **Orchestrator** coordinating 10 specialized **Lead** agents, each owning a distinct domain of the software development lifecycle.

Bulwark is not a runtime or framework - this repository contains the **design specifications** for the team: role definitions, responsibilities, interaction patterns, MCP server allocations, and workflow specs that can be used to instantiate the team in any compatible agent runtime.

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

## Repository Layout

```
bulwark/
├── README.md                    # This file
├── agents/                      # Per-agent specifications
│   ├── 00-team-overview.md      # Team composition and interaction map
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
├── config/                      # Cross-team configuration
│   ├── mcp-servers.md           # MCP server allocations per agent
│   └── team-rules.md            # Cross-team rules and conventions
└── workflows/                   # Team workflow specifications
    ├── task-lifecycle.md        # How a task flows through the team
    ├── dream-cycles.md          # Memory Lead dream cycle specs
    └── red-team-cycles.md       # Security Lead red team simulation specs
```

## Design Principles

1. **Single point of coordination** - The Orchestrator is the only cross-domain router; Leads do not delegate across each other without it.
2. **Clear ownership** - Every domain has exactly one Lead. Overlaps are resolved by the Orchestrator.
3. **Advisory by default** - Most Leads are advisory; gatekeeping authority is explicit and rare (UX Lead on user-facing changes, Memory Lead's secret-scrubbing rule).
4. **MCP-first tooling** - Capabilities are described via MCP servers, not bespoke integrations.
5. **Memory as a first-class team member** - The Memory Lead's dream cycles make the team self-improving over time.
6. **Loyal opposition** - The Critic/Adversary Lead exists specifically to prevent groupthink.

## Status

This is a greenfield design. See individual agent specs in `agents/` for full details.
