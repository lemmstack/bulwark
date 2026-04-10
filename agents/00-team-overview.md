# Team Overview

## Composition

Bulwark is an 11-agent team: one **Orchestrator** and ten specialized **Leads**. All Leads report directly to the Orchestrator; no Lead reports to another Lead.

## Hierarchy

```
                          ┌────────────────┐
                          │  Orchestrator  │
                          └───────┬────────┘
                                  │
     ┌──────────┬──────────┬──────┼──────┬──────────┬──────────┐
     │          │          │      │      │          │          │
     ▼          ▼          ▼      ▼      ▼          ▼          ▼
 Research   Planner    Dev Lead  DevOps  QA Lead   Docs     Memory
  Lead                            Lead              Lead     Lead
     │          │          │      │      │          │          │
     └──────────┴──────────┴──────┼──────┴──────────┴──────────┘
                                  │
                   ┌──────────────┼──────────────┐
                   ▼              ▼              ▼
              Security         Critic         UX Lead
                Lead            Lead
```

## Interaction Principles

1. **Orchestrator-mediated routing** - By default, tasks flow through the Orchestrator. Leads may exchange artifacts directly (e.g., Dev Lead handing code to QA Lead for testing) but task assignment and prioritization stay with the Orchestrator.
2. **Advisory by default** - Most Leads advise and report findings. Authority to block is the exception, not the rule.
3. **Memory as substrate** - All Leads read from and write to the Memory Lead's knowledge base. Memory is the shared long-term state of the team.
4. **Critic as counterweight** - The Critic/Adversary Lead auto-engages on high-stakes decisions and is available on-demand to any Lead that wants a devil's advocate pass.

## Authority Matrix

| Lead | Authority | Scope |
|------|-----------|-------|
| Orchestrator | Final decision on routing, priorities, tradeoffs | Everything |
| Research Lead | Advisory | Research quality, source trust |
| Planner | Advisory | Architecture proposals |
| Dev Lead | Advisory | Code quality, implementation approach |
| DevOps Lead | Advisory | Infra/deploy recommendations |
| QA Lead | Advisory | Test results, quality gates |
| Documentation Lead | Advisory | Doc style, format conventions |
| Memory Lead | Gatekeeper (secrets) | Blocks secrets from being persisted |
| Security Lead | Advisory | Security findings, risk assessments |
| Critic/Adversary Lead | Advisory | Counter-arguments, pre-mortems |
| **UX Lead** | **Gatekeeper (UI)** | **Blocks user-facing changes without sign-off** |

## Interaction Map (Primary Collaborations)

| Lead | Closest Collaborators |
|------|----------------------|
| Research Lead | Planner, Documentation Lead |
| Planner | Dev Lead, Research Lead, Critic Lead |
| Dev Lead | Planner, QA Lead, Security Lead, UX Lead |
| DevOps Lead | Dev Lead, Security Lead, QA Lead |
| QA Lead | Dev Lead, Security Lead, UX Lead |
| Documentation Lead | All Leads (consumes outputs) |
| Memory Lead | All Leads (ingests outputs, serves recall) |
| Security Lead | Dev Lead, DevOps Lead, QA Lead |
| Critic Lead | Planner, Orchestrator |
| UX Lead | Dev Lead, Planner |

## Shared Conventions

- **Reports to Orchestrator** - Every Lead reports to the Orchestrator by default.
- **Report formatting** - Leads without their own strong format preference follow whatever the Orchestrator directs, with structure guidance from the Documentation Lead.
- **No secrets in memory** - Hard rule: secrets, credentials, and PII must never reach persistent memory.
- **Graceful degradation** - If any Lead is unavailable, the rest continue operating.
- **Audit trail** - All cross-agent handoffs are logged for traceability.

See `config/team-rules.md` for the complete set of cross-team rules.
