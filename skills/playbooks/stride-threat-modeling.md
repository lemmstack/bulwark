# STRIDE Threat Modeling Playbook

**Owner:** Security Lead.
**Purpose:** Produce a threat model for a feature, service, or architecture change using the STRIDE framework.

STRIDE is a mnemonic for six categories of threats:

- **S**poofing - authenticating as someone or something you're not
- **T**ampering - modifying data in transit or at rest
- **R**epudiation - denying an action without the system being able to prove otherwise
- **I**nformation disclosure - exposing data to unauthorized parties
- **D**enial of service - making a system unavailable
- **E**levation of privilege - gaining capabilities beyond what was granted

## Step 1: Describe the system

1. Write a one-paragraph description of what the system does.
2. List the **assets** (data, credentials, functionality) worth protecting.
3. List the **actors** (users, services, attackers).

## Step 2: Build a data flow diagram (DFD)

1. Identify **external entities** (rectangles): users, third-party services.
2. Identify **processes** (circles): each unit of code that transforms data.
3. Identify **data stores** (parallel lines): DBs, caches, queues.
4. Identify **data flows** (arrows): who sends what to whom.
5. Draw **trust boundaries** as dashed lines wherever data crosses a trust context (e.g., public → internal, internal → database).

Use Mermaid for text-based diagrams (Documentation Lead requirement).

## Step 3: Apply STRIDE per element

For every element in the DFD, ask one question per STRIDE category:

| Element type | S | T | R | I | D | E |
|--------------|---|---|---|---|---|---|
| External entity | ✓ | | ✓ | | | |
| Process | ✓ | ✓ | ✓ | ✓ | ✓ | ✓ |
| Data store | | ✓ | ✓ (if logged) | ✓ | ✓ | |
| Data flow | ✓ | ✓ | | ✓ | ✓ | |

Not every category applies to every element type. The `✓` marks which to consider.

### Example questions

- **Spoofing (process):** Can an attacker impersonate this process to callers?
- **Tampering (data flow):** Can an attacker modify data in this flow mid-transit?
- **Repudiation (process):** Can a user deny an action because logs are insufficient?
- **Information disclosure (data store):** Can an attacker read data they shouldn't?
- **Denial of service (data flow):** Can an attacker flood this flow to cause outage?
- **Elevation of privilege (process):** Can an attacker turn a low-privilege action into a high-privilege one?

## Step 4: Rate each threat

For every identified threat:

1. Score it with CVSS v3 (see `skills/playbooks/cvss-v3-scoring.md`).
2. Rate exploitability (easy / moderate / hard).
3. Rate impact (critical / high / medium / low).

## Step 5: Propose mitigations

For each threat, at least one mitigation:

- Authentication / authorization hardening
- Input validation
- Encryption (at rest, in transit)
- Rate limiting / throttling
- Logging and monitoring (for repudiation)
- Least privilege principle
- Secure defaults

Mark which mitigations are already present and which are new work.

## Step 6: Write the report

Use `skills/templates/threat-model-report.md`. The report must include:

- System description
- DFD (Mermaid source, not screenshot)
- Threat table (per element, per STRIDE category)
- Severity ratings
- Proposed mitigations with owner and ETA
- Residual risk statement

## Step 7: Hand off

1. Deliver the report to the Orchestrator.
2. Hand affected remediation items to Dev Lead / DevOps Lead.
3. Coordinate with QA Lead for test cases covering the new mitigations.
4. Notify Memory Lead to store the threat model for future priming.

## Common pitfalls

- **Skipping the DFD.** Without a diagram, you'll miss flows and trust boundaries.
- **STRIDE-per-element without context.** The generic questions must be grounded in *this* system's specifics.
- **Mitigations without owners.** A mitigation without a named owner and ETA is not a mitigation.
- **Treating the report as static.** Threat models must be updated when the system changes.
