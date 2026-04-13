# Test Report: [Scope]

**Author:** QA Lead
**Date:** YYYY-MM-DD
**Target:** [PR / release / feature]
**Environment:** [dev / staging / prod-like]
**Related playbooks:** `skills/playbooks/root-cause-analysis.md`

## Summary

- **Overall status:** PASS | FAIL | PARTIAL
- **Critical defects:** [count]
- **High defects:** [count]
- **Medium defects:** [count]
- **Low defects:** [count]

## Scope

- **What was tested:** [list]
- **What was not tested:** [list — explicit]
- **Test plan reference:** [link]

## Test suite results

| Suite | Total | Pass | Fail | Skip | Duration |
|-------|-------|------|------|------|----------|
| Unit | | | | | |
| Integration | | | | | |
| E2E | | | | | |
| Accessibility | | | | | |
| Security (SAST) | | | | | |
| Performance | | | | | |

## Coverage

- **Line coverage:** [%] (baseline: [%])
- **Branch coverage:** [%] (baseline: [%])
- **Delta:** [+/- %]

## Defects

### D-001: [Title]
- **Severity:** Critical | High | Medium | Low
- **Reproduction:** [steps]
- **Expected:** [behavior]
- **Actual:** [behavior]
- **Environment:** [where reproduced]
- **Logs / screenshots:** [links]
- **Root cause (if known):** [per root-cause-analysis playbook]
- **Owner:** [Lead]
- **Status:** Open | Fixed | Accepted

(Repeat per defect.)

## Accessibility

[For user-facing changes. WCAG criteria results per `skills/playbooks/wcag-audit.md`.]

| Criterion | Result | Notes |
|-----------|--------|-------|

## Flaky tests

[Any tests that failed intermittently. Flaky tests are quality signals — investigate, don't ignore.]

## Test plan recommendations

- [Additions]
- [Removals]
- [Tightening]

## Handoff

- **To Dev Lead:** [defects to fix]
- **To Orchestrator:** [pass/fail signal + open questions]
- **To Security Lead:** [if security defects]
- **To UX Lead:** [if accessibility defects]
- **To Memory Lead:** [patterns to store]
