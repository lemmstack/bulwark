# Red Team Report: [Exercise Name]

**Mode:** Quick Probe | Full Red Team | Targeted Hunt | Purple Team
**Author:** Security Lead (+ QA Lead if Purple Team)
**Date:** YYYY-MM-DD
**Duration:** [hours]
**Related workflow:** `workflows/red-team-cycles.md`
**Related playbooks:** `skills/playbooks/purple-team-exercise.md`

## Scope

- **Target surface:** [services, endpoints, flows]
- **Attacker goals:** [explicit one-sentence goals]
- **In-scope techniques:** [categories or specific]
- **Out-of-scope techniques:** [explicit]
- **Environment:** [non-prod target]
- **Rules of engagement:** [link or inline]

## Baseline (Purple Team only)

| Detection hypothesis | Target window | Baseline status |
|----------------------|---------------|-----------------|

## Attacks attempted

### A-001: [Technique name]
- **Goal:** [which attacker goal this served]
- **Technique:** [category, specific approach]
- **Executed at:** [timestamp]
- **Expected outcome:** [what we thought would happen]
- **Actual outcome:** [what happened]
- **Detection:** [fired / late / missed / noisy]
- **Detection source:** [alert name, log source]
- **Severity if successful:** [Critical/High/Medium/Low]

(Repeat per attack.)

## Detection matrix (Purple Team)

| Outcome | Count | Examples |
|---------|-------|----------|
| Detected in time and actionable | | |
| Detected late | | |
| Detected but noisy | | |
| Not detected | | |

## Live fixes applied (Purple Team)

| Fix | Gap addressed | Status | Verified by re-attack? |
|-----|---------------|--------|------------------------|

## Findings

(Each finding cross-links to a `skills/templates/security-finding.md` entry.)

- SEC-YYYY-NNNN — [title]
- SEC-YYYY-NNNN — [title]

## Residual gaps

[What's still broken at the end of the exercise. Tracked as separate findings with owners and ETAs.]

## Lessons learned

- [Lesson 1]
- [Lesson 2]

## Recommendations

### Detection engineering
- [Recommendation]

### Remediation
- [Recommendation]

### Process
- [Recommendation]

## Handoffs

- **Dev Lead:** [items]
- **DevOps Lead:** [items]
- **QA Lead:** [items]
- **Memory Lead:** [patterns to store]
- **Orchestrator:** [summary + open risks]

## Sanitization note

This report has been scrubbed of details that would make it directly exploitable. Full PoCs live in restricted finding entries.
