# Design System Curation Playbook

**Owner:** UX Lead.
**Purpose:** Decide when to add a new component to the design system, when to evolve an existing one, and when to reject a proposal. Keep the system canonical.

## Rule: reuse before invention

Per `config/team-rules.md`, existing components must be used before introducing new ones. The UX Lead is the gatekeeper.

## Step 1: Inventory the proposal

A new UI element has come up. Document:

1. The use case (one sentence).
2. The team asking for it.
3. The proposed component (or variant on an existing component).
4. Screenshots or wireframes.

## Step 2: Check the existing system

Before entertaining a new component, exhaustively check what already exists:

1. Search the component library for the requested function.
2. Search for adjacent components that could be extended.
3. Search past ADRs for design system decisions.
4. Query Memory Lead for prior rejected proposals (avoid relitigating).

Make at least three attempts to fit the use case into an existing component.

## Step 3: Decide

One of four outcomes:

### Outcome A: Use existing

The use case fits an existing component, possibly with a documented variant. Close the proposal with the pointer.

### Outcome B: Extend existing

The use case requires an existing component to grow (new prop, new variant). The bar:

- The extension is **generalizable** (other teams will use it).
- The extension does not break existing consumers.
- The extension is covered by design tokens (no new hardcoded values).
- Accessibility is preserved (WCAG 2.2 AA minimum).

Write an extension spec; pair with Dev Lead for implementation.

### Outcome C: New component

The use case is genuinely novel. The bar is higher:

- The use case appears in at least two independent surfaces (not just one team's one screen).
- The component has a clear **single responsibility** (if it's doing too much, split it).
- Accessibility contract is defined up front (roles, labels, focus behavior, keyboard support).
- Design tokens are used for every color, spacing, radius, shadow.
- The component name is unambiguous and fits the existing naming convention.
- The component has documented props and usage examples.

Write a component spec; pair with Dev Lead for implementation; update the library index.

### Outcome D: Reject

The use case is:

- A one-off that doesn't generalize.
- A style variant that's out of scope for the system.
- In conflict with brand or a11y floors.

Document the rejection rationale. Memory Lead stores it to avoid rehashing.

## Step 4: Evolve design tokens

Whenever a component introduces a value (color, spacing, radius, typography), check whether it should be a new **design token** rather than a hardcoded value.

Tokens evolve carefully:

- New tokens require justification (one-off use ≠ token).
- Token renames are breaking changes - use aliasing for migration.
- Deprecated tokens must have a documented replacement and an expiry.

## Step 5: Document the change

Use `skills/templates/ux-review.md` with a "Design system changes" section. Include:

- Components added / extended / deprecated
- Tokens added / extended / deprecated
- Migration guidance for consumers
- Screenshots or Mermaid component diagrams (no binary assets without justification)

## Step 6: Coordinate with Documentation Lead

Design system changes must be reflected in the component library docs. Handoff artifact:

- Change summary
- Updated usage examples
- a11y annotations
- Migration guide (if breaking)

## Step 7: Coordinate with QA Lead

New or extended components must enter:

- Visual regression suite
- Accessibility test suite
- Keyboard navigation test plan

## Common pitfalls

- **Accepting every proposal.** The design system bloats and becomes unusable.
- **Rejecting to avoid work.** The system must serve real needs; being over-protective is also a failure.
- **Skipping token discipline.** Hardcoded values are design debt.
- **Ignoring a11y during intake.** Retrofitting a11y is expensive; bake it in at spec time.
- **No migration plan for deprecations.** Breaking consumers is a trust violation.
