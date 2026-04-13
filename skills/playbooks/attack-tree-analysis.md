# Attack Tree Analysis Playbook

**Owner:** Security Lead.
**Purpose:** Structure adversarial thinking around a specific attacker goal. Complements STRIDE — STRIDE enumerates threats by system element, attack trees enumerate paths to a goal.

## When to use

- You have a **specific attacker goal** in mind (e.g., "exfiltrate customer PII", "forge an admin session", "take down the payment service").
- You need to understand **alternative paths** to the same outcome.
- You want to prioritize defenses by **easiest path first**.

If you just have "what can go wrong with this feature," use STRIDE (`skills/playbooks/stride-threat-modeling.md`).

## Step 1: Define the root goal

One sentence. Be specific.

- Bad: "Attack the system."
- Good: "Read any user's email address from the profile API without authentication."

## Step 2: Enumerate first-level paths

Ask: "What are the high-level ways an attacker could achieve this goal?"

Example root: "Exfiltrate customer PII from the DB."

First-level nodes:
1. Compromise a DB credential.
2. Exploit an API endpoint that leaks data.
3. Compromise a backup snapshot.
4. Social engineer an operator.

Each first-level node is an **OR** — any one is sufficient.

## Step 3: Decompose each node

For each first-level node, ask "How?" until you reach concrete actions.

Example: "Compromise a DB credential"
- Steal from source code repo (secret scan bypass)
  - **AND** find unrotated credential
- Steal from CI variables
  - **AND** compromise a CI runner
- Phish a developer
  - **AND** bypass MFA

Mark **AND** nodes (all children required) vs **OR** nodes (any child suffices).

## Step 4: Annotate each leaf

For every leaf node (concrete action), annotate:

- **Cost to attacker** (low / medium / high)
- **Skill required** (script kiddie / intermediate / expert)
- **Detection likelihood** (low / medium / high)
- **Time required** (minutes / hours / days / weeks)

## Step 5: Compute path scores

For each root-to-leaf path:

- Cost = max of leaf costs along the path
- Skill = max of leaf skills along the path
- Detection = min of leaf detections along the path (weakest link)
- Time = sum of leaf times along the path

The **easiest path** is the one with lowest cost, lowest skill, lowest detection, lowest time.

## Step 6: Propose defenses

For each path, propose a defense that either:

- Breaks an **AND** node (forces attacker to accomplish every child, raising the cost)
- Raises the cost, skill, or detection of any leaf
- Adds a new required step the attacker must bypass

Prioritize defenses that break the **cheapest attacker path**.

## Step 7: Write the report

Use `skills/templates/threat-model-report.md` with an attack tree section. Include:

- Root goal statement
- Tree diagram (Mermaid — text-based per `workflows/handoff-protocols.md`)
- Path scoring table
- Cheapest path highlighted
- Proposed defenses with owner and priority

## Example Mermaid tree

```mermaid
graph TD
    A[Exfiltrate PII from DB] --> B[Compromise DB credential]
    A --> C[Exploit API endpoint]
    A --> D[Access backup snapshot]
    B --> B1[Steal from repo]
    B --> B2[Steal from CI]
    B --> B3[Phish developer]
    C --> C1[IDOR vulnerability]
    C --> C2[SQL injection]
    D --> D1[Access cloud backup without MFA]
```

## Common pitfalls

- **Too abstract.** Nodes must describe actions an attacker actually takes, not categories.
- **Over-branching.** Stop decomposing when a leaf is actionable and cheap to evaluate.
- **Ignoring AND nodes.** Marking everything as OR overestimates attacker freedom.
- **No defense proposals.** An attack tree without defenses is a briefing, not a plan.
