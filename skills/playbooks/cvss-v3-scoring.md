# CVSS v3.1 Scoring Playbook

**Owner:** Security Lead.
**Purpose:** Assign a consistent severity score to a vulnerability using CVSS v3.1 base metrics.

## CVSS severity tiers

Match Security Lead's severity tiers (`agents/09-security-lead.md`):

- **Critical:** 9.0 - 10.0
- **High:** 7.0 - 8.9
- **Medium:** 4.0 - 6.9
- **Low:** 0.1 - 3.9
- **None:** 0.0

## Base metric group

Eight metrics, two groups.

### Exploitability metrics

**Attack Vector (AV)** - how an attacker reaches the vulnerable component.
- `Network (N)` = 0.85 - remotely reachable over a network
- `Adjacent (A)` = 0.62 - same physical/logical network
- `Local (L)` = 0.55 - local access required (SSH, console)
- `Physical (P)` = 0.2 - physical access required

**Attack Complexity (AC)** - conditions beyond attacker control required to exploit.
- `Low (L)` = 0.77 - no special conditions, repeatable
- `High (H)` = 0.44 - depends on race conditions, specific configuration

**Privileges Required (PR)** - privileges the attacker needs before attacking.
- `None (N)` = 0.85 - unauthenticated
- `Low (L)` = 0.62 (0.68 if Scope=Changed) - basic user
- `High (H)` = 0.27 (0.50 if Scope=Changed) - admin

**User Interaction (UI)** - does exploitation require a victim's action?
- `None (N)` = 0.85 - no user action needed
- `Required (R)` = 0.62 - victim must click, install, etc.

### Impact metrics

**Scope (S)** - does exploitation affect components beyond the vulnerable one?
- `Unchanged (U)` - impact confined to vulnerable component
- `Changed (C)` - impact spreads to other components (e.g., sandbox escape)

**Confidentiality (C), Integrity (I), Availability (A)** - impact on each pillar.
- `None (N)` = 0.0
- `Low (L)` = 0.22
- `High (H)` = 0.56

## Step 1: Characterize the vulnerability

Write one sentence describing the vulnerability in concrete terms. Example:

> "An unauthenticated POST to /api/reset-password with a malformed JSON body causes the service to crash."

## Step 2: Score each metric

Walk through each metric. For each, pick the value that matches and write a one-line justification.

## Step 3: Compute the base score

Use the official CVSS v3.1 calculator: https://www.first.org/cvss/calculator/3.1

Produce the vector string. Example: `CVSS:3.1/AV:N/AC:L/PR:N/UI:N/S:U/C:N/I:N/A:H`

## Step 4: Map to severity tier

Map the numeric score to Critical/High/Medium/Low (see tiers above).

## Step 5: Environmental adjustment (optional)

If the score doesn't match real environmental exposure (e.g., the vulnerable endpoint is behind an internal-only firewall), apply environmental metrics. Document the adjustment with justification.

## Step 6: Record the score

In the security finding report (`skills/templates/security-finding.md`), record:

- Base score (numeric)
- Vector string
- Severity tier
- Justification for each metric choice
- CISA KEV flag (if applicable - override to at least High regardless of score)

## Example

**Finding:** SQL injection on unauthenticated public endpoint, allowing arbitrary read and write.

- AV: Network - `N` (public endpoint)
- AC: Low - `L` (standard SQLi technique)
- PR: None - `N` (unauthenticated)
- UI: None - `N` (no user action)
- S: Unchanged - `U` (contained to app)
- C: High - `H` (read all data)
- I: High - `H` (write any data)
- A: Low - `L` (possible DoS via large queries)

**Vector:** `CVSS:3.1/AV:N/AC:L/PR:N/UI:N/S:U/C:H/I:H/A:L`
**Base score:** 9.8
**Severity:** Critical

## Common pitfalls

- **Scoring reality, not abstract worst case.** If MFA blocks a path, the metric should reflect that.
- **Ignoring scope.** A sandbox escape is `S:C` - this dramatically raises impact.
- **Not recording the vector.** The vector string is required for reproducibility.
- **Treating CVSS as absolute truth.** CVSS is a starting point for triage, not the final priority. Use `skills/checklists/security-triage-checklist.md` for full triage.
