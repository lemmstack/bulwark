# Handoff Protocols

**Purpose:** Define the canonical artifact contracts for every Lead-to-Lead handoff. A handoff that doesn't follow the protocol is incomplete and should be returned.

**Gating checklist:** `skills/checklists/handoff-checklist.md`.

## Universal rules

1. **Artifact location is concrete.** A path, commit SHA, or URL. Never "in my context" or "you know where".
2. **Template compliance.** Every handoff follows a template from `skills/templates/` unless the Orchestrator explicitly overrides.
3. **Required fields populated.** No `TBD` or `TODO` in required sections.
4. **Provenance attached.** Authoring Lead, timestamp, sources cited.
5. **Acknowledgment expected.** Receiver either acts on it or explicitly acknowledges receipt.
6. **Open questions routed.** Not orphaned — each open question names a Lead or "Orchestrator decides".

## Handoff contracts by Lead pair

### Planner → Dev Lead

- **Artifact:** Implementation plan.
- **Template:** `skills/templates/implementation-plan.md`.
- **Required fields:** Goal, critical files, step-by-step phases, testing strategy, rollback plan, open questions, verification.
- **Related ADR:** Linked from the plan.
- **Acknowledgment:** Dev Lead reads and flags blockers before starting. Silent start = implicit acceptance.

### Planner → Documentation Lead

- **Artifact:** Accepted ADR.
- **Template:** `skills/templates/adr.md`.
- **Required fields:** Context, options, decision, consequences, follow-ups.
- **Follow-up:** Documentation Lead integrates into decision log and terminology glossary if new concepts arise.

### Critic Lead → Planner

- **Artifact:** Critique report.
- **Template:** `skills/templates/critique-report.md`.
- **Required fields:** Assumptions, pre-mortem, steelmanned alternatives, brutal take, recommendations.
- **Acknowledgment:** Planner addresses each recommendation (accept, mitigate, reject with reason) in the next plan revision.

### Security Lead → Dev Lead / DevOps Lead

- **Artifact:** Security finding or threat model.
- **Templates:** `skills/templates/security-finding.md`, `skills/templates/threat-model-report.md`.
- **Required fields:** Per template — CVSS, location, remediation, owner, ETA.
- **Severity routing:** Critical → immediate Orchestrator escalation. High → next business day. Medium → sprint. Low → release.
- **Acknowledgment:** Target Lead accepts the finding with a remediation plan or disputes with rationale.

### Security Lead → Memory Lead

- **Artifact:** Post-mortem, threat model, or red team report for storage.
- **Scrubbing:** Security Lead redacts exploitable details; Memory Lead applies gatekeeper rule for any remaining secrets.
- **Template:** `skills/templates/post-mortem.md` or `skills/templates/red-team-report.md`.

### UX Lead → Dev Lead

- **Artifact:** UX review.
- **Template:** `skills/templates/ux-review.md`.
- **Required fields:** Sign-off status (APPROVED / APPROVED WITH CHANGES / BLOCKED), WCAG findings, design specs, handoff notes.
- **Gate:** If BLOCKED, Dev Lead cannot merge user-facing code until sign-off is obtained or Orchestrator overrides with logged rationale.

### UX Lead → QA Lead

- **Artifact:** UX review (accessibility section) + test scenarios.
- **Required fields:** Specific WCAG criteria to validate, keyboard and screen reader flows, visual regression scenarios.
- **Acknowledgment:** QA Lead folds into the regression and accessibility test plans.

### QA Lead → Dev Lead

- **Artifact:** Test report with defects.
- **Template:** `skills/templates/test-report.md`.
- **Required fields:** Overall status, per-suite results, defects with severity and reproduction steps.
- **Routing:** Critical/High defects block merge (`skills/checklists/pre-merge-checklist.md`).

### QA Lead → DevOps Lead

- **Artifact:** Test report for release candidates.
- **Template:** `skills/templates/test-report.md`.
- **Acknowledgment:** DevOps Lead cross-checks against `skills/checklists/pre-deploy-checklist.md`.

### DevOps Lead → Orchestrator

- **Artifact:** Ops summary (deploys) or post-mortem (incidents).
- **Templates:** `skills/templates/ops-summary.md`, `skills/templates/post-mortem.md`.
- **Required fields:** Timeline, impact, verification, action items.

### Research Lead → Planner / Orchestrator

- **Artifact:** Research briefing.
- **Template:** `skills/templates/research-briefing.md`.
- **Required fields:** Question, TL;DR, findings with citations, gaps, recommendations.
- **Acknowledgment:** Planner cites the briefing in subsequent ADRs when relevant.

### Memory Lead → any Lead

- **Artifact:** Memory bundle (retrieval) or dream report.
- **Template:** `skills/templates/dream-report.md` or inline bundle per `skills/playbooks/semantic-retrieval-ranking.md`.
- **Required fields:** Ranked entries with source, confidence, recency, rationale.
- **Gaps:** Honest flagging when memory cannot answer — no padding.

### Router → Orchestrator

- **Artifact:** Routing recommendation.
- **Template:** `skills/templates/routing-recommendation.md`.
- **Required fields:** Classification, recommended Leads, sequencing, auto-engaged Leads, checklists, confidence.
- **Acknowledgment:** Orchestrator follows or documents override.

### Documentation Lead → any Lead

- **Artifact:** Format templates, style guide updates.
- **Role:** Documentation Lead owns template evolution. Other Leads propose changes; Documentation Lead ratifies.

## File format & location conventions

- **Reports and reviews:** Markdown in the repo, per the template's location guidance.
- **Diagrams:** Mermaid or PlantUML text source, never binary screenshots (per `agents/07-documentation-lead.md` Rule 4).
- **Memory entries:** `memory/<type>/<date>/<id>.md` per `agents/08-memory-lead.md` layout.
- **Findings and defects:** Tracked in the issue system with a unique ID that cross-references the artifact.

## Violation handling

A handoff that fails the `skills/checklists/handoff-checklist.md` gates should be returned to the sender with the specific items that failed. The Orchestrator is informed if the return stalls work.
