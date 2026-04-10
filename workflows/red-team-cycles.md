# Red Team Cycles

One of two signature capabilities of the Security Lead (the other being Threat Intel Feeds). Red team cycles are scheduled or triggered offensive exercises where the Security Lead role-plays an attacker against the team's own output.

## Principles

1. **Adversarial mindset** - During a red team cycle, Security Lead abandons its defensive framing and actively tries to break the team's work.
2. **Scoped engagement** - Every red team run has explicit scope, goals, and rules of engagement.
3. **Non-destructive** - Simulations model attacks; they do not actually degrade production systems without explicit sign-off.
4. **Actionable reports** - Findings come with exploitability ratings, not just "this is bad."
5. **Auditable** - Red team runs and outputs are logged just like dream cycles.

## Modes

There are **four** red team modes.

### 1. Quick Probe

**Trigger**: After each major feature lands
**Scope**: A single component or API surface
**Duration**: Short (targeted)

**Process**:
1. Identify the entry points of the new feature.
2. Enumerate the threat model for those entry points.
3. Attempt common attack vectors relevant to the surface (injection, auth bypass, rate-limit evasion, etc.).
4. Rate findings by exploitability (trivial / moderate / hard).
5. Produce a focused attack report.

**Output**: Quick Probe report with exploitability-rated findings for the feature.

### 2. Full Red Team

**Trigger**: Weekly or on major release
**Scope**: End-to-end system
**Duration**: Long (thorough)

**Process**:
1. Survey the full attack surface across all running services.
2. Build or refresh the kill-chain model.
3. Attempt multi-step exploit chains (not just single-vector).
4. Assess lateral movement potential if an initial foothold is achieved.
5. Test privilege escalation paths.
6. Evaluate data exfiltration possibilities.
7. Produce a comprehensive kill-chain report with prioritized findings.

**Output**: Full kill-chain report with prioritized findings and recommended mitigations.

### 3. Targeted Hunt

**Trigger**: On-demand by the Orchestrator
**Scope**: Specific concern area (e.g., "auth system", "payment flow", "admin console")
**Duration**: Variable

**Process**:
1. Orchestrator provides the concern area and any specific worry.
2. Security Lead deep-dives into that area only.
3. Pursues the suspected weakness aggressively.
4. Produces a focused report on that vector.

**Output**: Deep-dive report on the requested attack vector.

### 4. Purple Team

**Trigger**: On demand, jointly with QA Lead
**Scope**: Detection capabilities + offensive capabilities
**Duration**: Variable

**Process**:
1. Security Lead plays the attacker (red).
2. QA Lead (with DevOps Lead observability) plays the defender (blue).
3. Security Lead runs a sequence of attack actions.
4. QA Lead + DevOps Lead attempt to detect each action via logs, metrics, and tests.
5. Gaps are identified where attacks succeeded without detection.
6. Joint report produced documenting detection coverage.

**Output**: Purple team report on detection gaps and mitigations.

## Interaction with Other Agents

- **Orchestrator** triggers Targeted Hunts and Purple Teams.
- **QA Lead** co-runs Purple Team exercises and consumes abuse cases generated during any mode.
- **Dev Lead** receives exploitability findings and prioritizes remediations.
- **DevOps Lead** supports Purple Team with observability data.
- **Memory Lead** stores red team reports for historical pattern analysis and feeds them back during task priming.
- **Critic Lead** can consume red team findings as input for pre-mortems.

## Rules

1. **No production impact** - Simulations must not degrade running services unless explicitly approved.
2. **Sandboxed where possible** - Prefer staging or isolated environments for destructive tests.
3. **Disclosure** - Findings disclosed to the Orchestrator and affected Leads; not shared externally without approval.
4. **Retention** - Red team reports are stored but gated to prevent them becoming a map for real attackers if the knowledge base is ever compromised.
5. **Advisory only** - Like all Security Lead output, findings are advisory. The Orchestrator decides remediation priority.
6. **Psychological safety** - Red team findings are about systems, not people. No Lead is blamed for findings; the purpose is to learn.
