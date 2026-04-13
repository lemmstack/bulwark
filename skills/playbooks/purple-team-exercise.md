# Purple Team Exercise Playbook

**Owners:** Security Lead (offense), QA Lead (defense).
**Purpose:** Coordinated offense + defense exercise in a single session. Unlike red team (offense only) or blue team (defense only), purple team iterates tightly: attack, detect, fix, re-attack.

The canonical red team cycle spec is in `workflows/red-team-cycles.md`. This playbook is specific to the Purple Team mode.

## When to run

- Before a major release touching security-sensitive surfaces
- After a significant architectural change
- As part of a post-mortem follow-up (validate the fix holds)
- Periodically (quarterly) for baseline health

## Pre-requisites

1. Both Security Lead and QA Lead are available for the session.
2. A non-production environment exists that mirrors production.
3. Monitoring and detection tools are wired into the non-prod environment.
4. An incident response channel exists (even if simulated).
5. The target surface is defined.

## Step 1: Scope the exercise

Document:

- **Target surface** - one or more services, endpoints, or flows
- **Attacker goal(s)** - one-sentence outcomes (e.g., "steal a user session without MFA")
- **In-scope techniques** - what the offense is allowed to use (OWASP categories, specific CVEs, credential attacks)
- **Out-of-scope techniques** - what is not allowed (DoS, destructive actions, anything prod-touching)
- **Duration** - fixed time box (e.g., 4 hours)
- **Rules of engagement** - how to abort if something goes wrong

## Step 2: Baseline detection capability

Before any attack, QA Lead confirms:

- Logging is on and capturing the target surface
- Alerts are wired for the target surface
- Dashboards show baseline traffic
- Detection rules that should fire on the in-scope techniques are documented

This is the hypothesis: "When we do X, we expect detection Y to fire within Z seconds."

## Step 3: Attack round 1

Security Lead executes the first attack. For each attack:

- Record the technique
- Record the timestamp
- Record what the offense expected to happen
- Execute

Do not look at detection output yet.

## Step 4: Defense observation

QA Lead observes detections independently. Without knowing what Security Lead did, QA Lead records:

- Alerts that fired
- Logs that captured the activity
- Dashboards that showed anomalies
- When each signal appeared

## Step 5: Compare

Come together. For each attack:

- Did detection fire?
- Did detection fire in time (within the target window)?
- Did detection fire in a way that would actually alert a human?
- Did detection fire but get lost in noise?
- Were there false negatives (attack succeeded, no detection)?
- Were there false positives (detection fired but wasn't actionable)?

Score each attack on a detection matrix:

| Outcome | Count |
|---------|-------|
| Detected in time and actioned | |
| Detected late | |
| Detected but noisy | |
| Not detected | |

## Step 6: Fix gaps

For each gap (undetected, detected late, too noisy):

- **Short-term fix** - tune the existing rule, add an alert, reduce noise
- **Long-term fix** - broader detection capability, new logging, architecture change

Fix the short-term gaps *during the exercise*. This is what makes purple team different from red team: the fix happens live, and the same attack is re-run.

## Step 7: Attack round 2 (re-test)

Re-run the attacks that previously slipped past detection. Confirm the fixes hold. If they don't, iterate.

This iteration is the core value: attack → detect → fix → re-attack.

## Step 8: Document lessons

Use `skills/templates/red-team-report.md` with a "Purple Team" section. Include:

- Scope
- Baseline detections
- Attacks attempted (anonymized if sensitive)
- Detection matrix results
- Fixes applied during the exercise
- Residual gaps (what's still broken)
- Recommendations for longer-term detection engineering

## Step 9: Hand off

- **To Dev Lead / DevOps Lead:** residual gap remediation
- **To Memory Lead:** store patterns for future priming
- **To Orchestrator:** summary and open risks
- **To Critic Lead:** pre-mortem the residual gaps

## Rules of engagement

- **No production.** Ever. If production is the only place the vulnerability can be tested, the surface is broken and needs a non-prod target.
- **Blameless.** Detections that fail are system failures, not individual failures. Apply `config/team-rules.md` post-mortem culture.
- **Time-boxed.** The exercise ends on time. Gaps at the end become tracked findings, not indefinite sessions.
- **Independent observation.** QA Lead does not peek at Security Lead's attack script during the observation phase.
- **Scrubbed reporting.** Reports do not include exploitable details that would turn the report itself into a weapon.

## Common pitfalls

- **Treating it as a competition.** Purple team is collaborative. The goal is detection engineering, not winning.
- **Skipping baseline.** Without a hypothesis, you can't score detection.
- **Not fixing live.** If you defer all fixes, you've run a red team, not a purple team.
- **Ignoring false positives.** Noise is a detection failure even if alerts fire.
- **Using production.** Non-negotiable. Purple team lives in non-prod.
