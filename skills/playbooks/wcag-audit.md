# WCAG 2.2 Audit Playbook

**Owner:** UX Lead.
**Purpose:** Assess a user-facing surface against WCAG 2.2 AA (the Bulwark floor for public surfaces).

**Accessibility is a floor, not a ceiling.** Public-facing surfaces must meet AA minimum. This playbook finds gaps; remediation is a Dev Lead task.

## Step 1: Scope the audit

Write down:

1. The specific surfaces being audited (URLs, component paths, screens).
2. The user flows to test (e.g., "sign up", "checkout", "change password").
3. The devices and assistive technologies in scope (desktop, mobile, screen reader, keyboard only).
4. Target conformance level (AA for public surfaces; AAA only if explicitly required).

## Step 2: Test with assistive tech

### Keyboard-only

- Tab through every interactive element.
- Confirm the tab order is logical (top to bottom, left to right, follows visual flow).
- Confirm every interactive element is reachable.
- Confirm there's a visible focus indicator (2.4.7 Focus Visible).
- Confirm there are no keyboard traps (2.1.2 No Keyboard Trap).
- Confirm `Esc` closes modals and menus (2.1.1 Keyboard).

### Screen reader

Use at least one of: NVDA (Windows), VoiceOver (macOS/iOS), TalkBack (Android), JAWS (Windows).

- Every interactive element has an accessible name (4.1.2 Name, Role, Value).
- Images have meaningful `alt` text or are marked decorative (1.1.1 Non-text Content).
- Headings are used hierarchically (h1 → h2 → h3, no skips) (1.3.1 Info and Relationships).
- Form fields have associated labels (3.3.2 Labels or Instructions).
- Errors are announced (3.3.1 Error Identification, 4.1.3 Status Messages).
- Dynamic content updates are announced via `aria-live` (4.1.3).

### Reduced motion

- Check `prefers-reduced-motion` is respected (2.3.3 Animation from Interactions).

### Zoom & reflow

- Zoom to 200%: no horizontal scroll, no cut-off content (1.4.10 Reflow).
- Zoom to 400%: content still usable (1.4.10).
- Change text spacing per WCAG 1.4.12: line height 1.5, paragraph spacing 2x font size, letter spacing 0.12em, word spacing 0.16em.

## Step 3: Automated scan

Run an automated scanner:

- **axe-core** via `@axe-core/cli` or browser extension
- **Lighthouse accessibility audit**
- **Pa11y** for CI integration

Automated scans catch ~30-40% of issues. They are necessary but never sufficient. Always combine with manual testing.

## Step 4: Check color contrast

- Normal text: 4.5:1 minimum (1.4.3 Contrast Minimum)
- Large text (18pt or 14pt bold): 3:1 minimum
- UI components and graphical objects: 3:1 minimum (1.4.11 Non-text Contrast)
- Focus indicators: 3:1 against adjacent colors (WCAG 2.2 new: 2.4.11)

Tools: WebAIM Contrast Checker, Stark, Figma contrast plugin.

## Step 5: Check WCAG 2.2 new criteria

WCAG 2.2 added nine new criteria. Check these specifically:

- **2.4.11 Focus Not Obscured (Minimum)** - focused element is not fully hidden by other content
- **2.4.12 Focus Not Obscured (Enhanced)** - focused element is not hidden at all (AAA)
- **2.4.13 Focus Appearance** - focus indicator has minimum size and contrast
- **2.5.7 Dragging Movements** - drag actions have a non-drag alternative
- **2.5.8 Target Size (Minimum)** - touch targets 24x24 CSS pixels minimum
- **3.2.6 Consistent Help** - help is in consistent location
- **3.3.7 Redundant Entry** - don't make users re-enter the same info in a session
- **3.3.8 Accessible Authentication (Minimum)** - auth does not rely on cognitive function test
- **3.3.9 Accessible Authentication (Enhanced)** - (AAA)

## Step 6: Document findings

Use `skills/templates/ux-review.md`. For each finding:

- WCAG success criterion (e.g., 1.4.3 Contrast Minimum)
- Location (URL, component path, screenshot description)
- Severity (Critical / Serious / Moderate / Minor - map to Bulwark severity tiers)
- How it was found (automated / keyboard / screen reader / visual inspection)
- Impact on users (who is affected, how severely)
- Remediation suggestion

## Step 7: Sign-off decision

Based on findings, the UX Lead issues one of:

- **APPROVED** - no AA gaps
- **APPROVED WITH CHANGES** - minor gaps, fix before next release
- **BLOCKED** - Critical/Serious AA gaps, must fix before merge

Record the decision in the handoff to Dev Lead.

## Step 8: Hand off to Dev Lead and QA Lead

- Dev Lead: remediate the Critical/Serious issues.
- QA Lead: incorporate the findings into the regression test plan so they don't regress.

## Common pitfalls

- **Trusting automated scans alone.** They miss most semantic and flow issues.
- **Testing without assistive tech.** Keyboard-only and screen reader passes are non-negotiable.
- **Ignoring reduced motion.** Animation-heavy designs break users with vestibular disorders.
- **Conflating "looks accessible" with "is accessible".** A visually clean design can still fail screen readers.
- **Not citing WCAG criteria.** Findings without criterion citations can't be disputed or learned from.
