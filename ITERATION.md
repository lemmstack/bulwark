# Iterating on Bulwark

Bulwark is designed to be tweaked as you use it. Every Lead spec, skill, workflow, and template lives in a plain markdown file on a branch you control. The intended loop is: **run it → notice friction → tweak one file → commit → restart → re-run**. This file is the short playbook for that loop.

## Prerequisites

- You are inside `/home/user/bulwark` with Claude Code running.
- `CLAUDE.md` primes the main session as Orchestrator.
- `.claude/agents/*.md` defines 11 subagents (router + 10 Leads).

If any of those are missing, Bulwark is not wired up — see the 5-commit history on `claude/custom-agent-team-design-sv8Jt`.

## The loop

1. **Start a Claude Code session** in `/home/user/bulwark`.
2. **Give it real work**, not test work. Synthetic tasks don't surface real friction.
3. **Observe**:
   - Which Leads got invoked?
   - Did the router get called when it should have?
   - Did Leads read the playbooks and templates you'd expect?
   - Did outputs follow the templates?
   - Did gatekeepers (UX, Memory) engage correctly?
   - Where did the team stumble, repeat itself, or drop context?
4. **Capture friction** in `ITERATION_NOTES.md` (see below).
5. **Tweak one thing.** One file, one focused change. Examples:
   - Add a bullet to a Lead's Required Reading.
   - Tighten a checklist item.
   - Add a playbook step.
   - Adjust a template field.
   - Refine CLAUDE.md's fast-path table.
6. **Commit with a prefix** (see conventions below).
7. **Restart Claude Code** so the change loads.
8. **Re-run the same task** (or a similar one) and watch for the improvement.
9. **If it made things worse**, `git revert <sha>`. Each tweak is its own commit, so reverts are clean.
10. **Periodically ask Memory Lead for a Deep Dream** to extract patterns from recent tweaks.

## Commit message conventions

Use a short prefix so `git log --oneline` is scannable.

- `tweak:` — refinement to an existing agent, skill, workflow, or template
- `feat:` — new skill, workflow, agent, or capability
- `fix:` — correcting something broken
- `docs:` — pure documentation or clarity changes
- `revert:` — rolling back a prior tweak that didn't help

Examples:

```
tweak: planner now reads root-cause-analysis before ADRs on fixes
feat: add skills/playbooks/api-versioning.md
fix: router no longer skips ux-lead on form changes
docs: expand ITERATION.md with common friction patterns
revert: dev-lead strict mode (regressed on bug fixes)
```

## ITERATION_NOTES.md (optional scratchpad)

A freeform file where you jot observations as you go. Unstructured — whatever is useful in the moment. Template:

```
## 2026-04-13 — auth refactor task

- Router didn't consult security-lead even though this touches auth.
  Expected it to per the "hidden security implications" rule.
  Fix: tighten router heuristic? or CLAUDE.md fast-path table?

- Planner produced a plan without steelmanned alternatives.
  Expected this per pre-adr-checklist item 5.
  Fix: planner Required Reading already includes steelmanning.md; maybe
  the checklist needs to be referenced as a gate, not just background.
```

Keep it or gitignore it — your call. If you want it gitignored, add `ITERATION_NOTES.md` to `.gitignore`. If you want a history of your observations, commit it with `docs:` prefix.

## What to tweak first

When Bulwark underperforms, the most common fixes (in order of likelihood):

1. **Priming was weak.** Memory Lead didn't return useful context. Fix the retrieval ranking or the priming query.
2. **Wrong Lead got the task.** Adjust CLAUDE.md's fast-path table or the router's heuristic.
3. **Lead didn't read the right playbook.** Add it to Required Reading in the subagent file.
4. **Output wasn't in the template shape.** Tighten the Output section in the subagent file or the template itself.
5. **Gatekeeper was skipped.** Check that the escalation path and gate are referenced in the subagent and CLAUDE.md.
6. **Critic wasn't auto-engaged.** Check the high-stakes protocol in CLAUDE.md.
7. **Checklist was not enforced.** Make the gate more explicit — put the checklist in the Gates section of the subagent.

## What not to tweak

- **Don't rewrite multiple Leads at once.** Change one thing, observe, decide.
- **Don't skip the restart.** Subagent file changes require a fresh Claude Code session to load.
- **Don't tune for one failure.** Tweak for patterns, not single incidents.
- **Don't abandon the branch.** The whole value of commit-per-tweak is the reversible history.

## Verifying a tweak helped

After a tweak, before committing the next:

1. Re-run the same task or a very similar one.
2. Compare behavior explicitly. Did the tweak address the friction?
3. Check that nothing else regressed. A tweak that fixes one Lead shouldn't break another.
4. If it helped but is imperfect, commit it anyway — small improvements compound. If it didn't help, revert cleanly.

## Periodic Deep Dream

Every week or so, ask Memory Lead:

> "Run a Deep Dream across the recent tweak commits. What patterns are emerging? What's the team repeatedly getting wrong? Any blind spots?"

Memory Lead will produce a dream report. Use the insights to drive the next round of tweaks — especially structural ones (new workflows, new checklists, new playbooks) that individual per-Lead tweaks don't address.

## Branch

All iteration happens on `claude/custom-agent-team-design-sv8Jt`. Merge upstream only when you're satisfied the branch represents a stable improvement. Until then, keep it cheap and local.
