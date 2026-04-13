# Threat Model Report: [System / Feature Name]

**Author:** Security Lead
**Date:** YYYY-MM-DD
**Methodology:** STRIDE | Attack Tree | Hybrid
**Related playbooks:** `skills/playbooks/stride-threat-modeling.md`, `skills/playbooks/attack-tree-analysis.md`

## Scope

- **In scope:** [services, components, data flows]
- **Out of scope:** [explicitly excluded]
- **Environment:** [dev / staging / prod]

## System description

[One paragraph. What the system does, who uses it, what data it handles.]

## Assets

| Asset | Type | Sensitivity | Owner |
|-------|------|-------------|-------|

## Actors

| Actor | Trust level | Capabilities | Motivation |
|-------|-------------|--------------|-----------|

## Data flow diagram

```mermaid
graph TD
    %% Insert DFD here per stride-threat-modeling playbook
```

**Trust boundaries:** [list, referenced from diagram]

## STRIDE analysis

| Element | S | T | R | I | D | E | Threats identified |
|---------|---|---|---|---|---|---|--------------------|

(For each threat, link to detailed finding below.)

## Attack trees (if applicable)

```mermaid
graph TD
    Goal[Attacker goal statement]
    Goal --> Path1[...]
```

**Cheapest path:** [identified path, scoring]

## Threats

### T-001: [Threat title]
- **Element:** [DFD element]
- **Category:** [STRIDE letter]
- **Description:** [what the attacker does]
- **CVSS:** [score, vector string]
- **Severity:** [Critical / High / Medium / Low]
- **Exploitability:** [easy / moderate / hard]
- **Mitigation:** [proposed]
- **Owner:** [Lead]
- **Status:** [Open / Mitigated / Accepted]

(Repeat per threat.)

## Mitigation summary

| Mitigation | Threats addressed | Owner | ETA | Status |
|------------|-------------------|-------|-----|--------|

## Residual risk

[What risks remain after mitigations? Who accepted them?]

## Recommendations

- [Prioritized list]

## Links

- Related ADRs: [list]
- Related findings: [list]
- Memory references: [list]
