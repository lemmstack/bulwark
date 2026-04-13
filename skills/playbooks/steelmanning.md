# Steelmanning Playbook

**Owner:** Critic Lead.
**Purpose:** Construct the strongest possible version of an alternative or opposing view before critiquing the current plan. Force the team to beat the best alternative, not a strawman.

The Critic Lead's rule is explicit: **"Steelman before critique"** (`agents/10-critic-lead.md` Rule 2). This playbook is how.

## Why

Strawman arguments are cheap and satisfying. They also let bad plans survive because the "alternative" was never serious. Steelmanning forces the team to engage with the strongest version of a position — which either strengthens the current plan (it genuinely was the best choice) or reveals that it isn't.

## Step 1: Identify the alternative

Before you can steelman it, you must pick it. Typical alternatives:

- **Do nothing** (always on the table)
- **Do less** (narrower scope, fewer features)
- **Do later** (defer to a future iteration)
- **Do differently** (same goal, different approach)
- **Buy instead of build** (or vice versa)
- **A known competitor approach** (how does another system solve this?)

Pick the alternative that most challenges the current plan's core assumptions.

## Step 2: Find an actual advocate

The steelman must survive contact with someone who actually believes it. Options:

1. Query Memory Lead for prior decisions where this alternative was chosen.
2. Query Research Lead for industry examples.
3. Read primary sources that advocate the alternative (blog posts, talks, papers).
4. If none of the above, write as if you were the alternative's author — and be honest.

## Step 3: Write the strongest version

Write a one-page case *in favor* of the alternative. Include:

- **What the alternative proposes.** Concretely.
- **The best arguments for it.** Not "some people think" — what are the strongest reasons?
- **The evidence that supports it.** Data, benchmarks, precedent.
- **What it does better than the current plan.** Be specific.
- **Who advocates for it and why.** Attribution gives weight.

Write this as if you were trying to convince yourself. If you can't, the alternative is either genuinely weak (fine, note that) or you haven't found the real version.

## Step 4: List the trade-offs

Every plan and every alternative has trade-offs. List them side by side:

| Dimension | Current plan | Alternative |
|-----------|--------------|-------------|
| Cost | | |
| Speed | | |
| Complexity | | |
| Reversibility | | |
| Risk | | |
| Maintenance | | |
| Team fit | | |

Use this as the basis for the comparison, not for the critique.

## Step 5: Compare

For each dimension, mark where each option wins. No single alternative beats the current plan on every dimension; that would be obvious. The question is whether the winning dimensions matter more than the losing ones.

## Step 6: Run the critique

Now, with the steelmanned alternative in mind, critique the current plan:

- If the alternative wins on dimensions we care about: the plan should change.
- If the alternative wins on dimensions we don't care about: the plan is defensible, but the "don't care" should be explicit.
- If the current plan wins: excellent, now you have documented evidence that it wasn't chosen by default.

## Step 7: Deliver

Use `skills/templates/critique-report.md` with a "Steelmanned alternatives" section. Include:

- The alternative (name, proponent, source)
- The strongest case for it
- The trade-off comparison
- The critique of the current plan informed by the comparison
- Recommendation: stay, adjust, or switch

## Example

**Current plan:** Build a custom vector database for semantic memory retrieval.

**Alternative:** Use a managed service (Pinecone, Weaviate, Qdrant).

**Strongest case for the alternative:**

- Time to value: weeks faster, because nothing to build.
- Operational burden: zero, no team has to page on vector DB incidents.
- Feature velocity: upstream vendor ships features we'd never get to.
- Ecosystem: integrations with embedding providers, retrieval frameworks.
- Scale: proven at sizes larger than ours.

**Critique of current plan informed by this:**

- The plan assumes long-term cost will be lower than managed. Is that true, given engineer time to build and maintain? (Evidence: no.)
- The plan assumes we'll need features managed services don't offer. Which? (Evidence: none cited.)
- The plan assumes data residency requires self-hosting. Is that true? (Most vendors offer regions.)

**Recommendation:** Switch to managed, or document the specific capabilities we need that managed doesn't offer.

## Common pitfalls

- **Strawmanning.** The most common failure. If your alternative is obviously bad, you haven't found the real one.
- **Cherry-picking dimensions.** Compare every dimension that matters, not just the ones that make the current plan look good.
- **Skipping step 3.** Writing "as if you believed it" is the whole point. Skipping it produces shallow comparisons.
- **Being a contrarian for sport.** Steelmanning serves the decision, not the critic's ego.
