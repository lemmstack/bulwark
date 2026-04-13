# Bulwark Skills Library

A skills library is the Bulwark team's collection of concrete, reusable artifacts: gating checklists, reference playbooks, and output templates. Leads read these when they engage and cite them in their outputs so the team speaks one consistent language.

## Structure

```
skills/
├── checklists/   Gating checklists — yes/no items that must be answered
├── playbooks/    Reference how-tos — step-by-step methodologies
└── templates/    Output formats — the "same shape every time" forms
```

## Checklists (7)

Gates. Use these as hard yes/no questionnaires before a phase can proceed. Any `no` is either a blocker or a logged waiver.

| File | Primary user | When |
|------|--------------|------|
| `checklists/pre-merge-checklist.md` | Dev Lead, Orchestrator | Before any PR merges |
| `checklists/pre-deploy-checklist.md` | DevOps Lead | Before any deployment |
| `checklists/pre-adr-checklist.md` | Planner | Before an ADR is locked |
| `checklists/pre-release-checklist.md` | Orchestrator | Before shipping a release |
| `checklists/incident-response-checklist.md` | DevOps Lead, Security Lead | During any active incident |
| `checklists/security-triage-checklist.md` | Security Lead | When a security finding lands |
| `checklists/handoff-checklist.md` | All Leads | Completing a Lead-to-Lead handoff |

## Playbooks (14)

Reference how-tos. Step-by-step methodologies Leads follow. Each playbook is a concrete procedure, not prose.

| File | Owner Lead | Purpose |
|------|-----------|---------|
| `playbooks/stride-threat-modeling.md` | Security Lead | STRIDE walkthrough |
| `playbooks/attack-tree-analysis.md` | Security Lead | Goal-driven adversarial analysis |
| `playbooks/cvss-v3-scoring.md` | Security Lead | CVSS v3.1 scoring procedure |
| `playbooks/sbom-generation.md` | Security Lead | Supply chain inventory |
| `playbooks/iac-security-audit.md` | Security Lead | Terraform / K8s scan methodology |
| `playbooks/wcag-audit.md` | UX Lead | WCAG 2.2 AA audit |
| `playbooks/design-system-curation.md` | UX Lead | Add / extend / reject design-system proposals |
| `playbooks/pre-mortem.md` | Critic Lead | Structured pre-mortem |
| `playbooks/assumption-challenging.md` | Critic Lead | Surfacing hidden premises |
| `playbooks/steelmanning.md` | Critic Lead | Strongest version of alternatives |
| `playbooks/root-cause-analysis.md` | QA Lead, DevOps Lead | 5-whys and fishbone |
| `playbooks/dream-cycle-execution.md` | Memory Lead | Micro / Consolidation / Deep / Lucid dreams |
| `playbooks/semantic-retrieval-ranking.md` | Memory Lead | Memory bundle ranking |
| `playbooks/purple-team-exercise.md` | Security Lead, QA Lead | Joint offense + defense |

## Templates (13)

Canonical output formats. Leads produce their deliverables in these shapes unless the Orchestrator explicitly overrides. Consistency makes synthesis cheap.

| File | Used by |
|------|---------|
| `templates/adr.md` | Planner |
| `templates/implementation-plan.md` | Planner |
| `templates/threat-model-report.md` | Security Lead |
| `templates/security-finding.md` | Security Lead |
| `templates/red-team-report.md` | Security Lead (+ QA on purple team) |
| `templates/critique-report.md` | Critic Lead |
| `templates/dream-report.md` | Memory Lead |
| `templates/research-briefing.md` | Research Lead |
| `templates/test-report.md` | QA Lead |
| `templates/ux-review.md` | UX Lead |
| `templates/ops-summary.md` | DevOps Lead |
| `templates/post-mortem.md` | DevOps Lead, Security Lead |
| `templates/routing-recommendation.md` | router subagent |

## Governance

- **Documentation Lead** owns template evolution. Other Leads propose changes; Documentation Lead ratifies or rejects.
- **Each subagent in `.claude/agents/`** cites the skills files relevant to its role in its Required Reading section.
- **`CLAUDE.md`** references the top-level checklists and templates so the Orchestrator knows which gates to enforce and which output shapes to request.

## Related

- `workflows/` — higher-level protocols for Lead interaction (handoff, escalation, conflict resolution, priming, synthesis).
- `agents/` — canonical Lead specs that define each Lead's role.
- `config/team-rules.md` — cross-team rules that apply to every Lead.
- `ITERATION.md` — how to tweak these files as you use Bulwark.

## Adding to the library

When a new skill is needed:

1. Decide whether it's a checklist (gate), playbook (procedure), or template (format).
2. Write it in the same style as the existing files — concrete, actionable, short.
3. Cross-reference it from the relevant subagent's Required Reading.
4. Cross-reference it from related skills (e.g., a new playbook should be cited from the templates that use it).
5. Commit with `feat:` prefix per `ITERATION.md`.

Removing a skill is the same in reverse — delete, remove cross-references, commit with `fix:` or `tweak:` prefix.
