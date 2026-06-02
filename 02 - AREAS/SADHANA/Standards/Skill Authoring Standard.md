---
title: "Skill Authoring Standard"
description: "Rules for authoring and maintaining SMRITI skills — size limit, frontmatter conventions, model_class declaration, sub-agent delegation patterns, and the pre-add cap gate."
created: 2026-05-16
updated: 2026-05-16
tags: [smriti, sadhana]
---

# Skill Authoring Standard

> Rules that apply when creating, refactoring, or retiring a SKILL.

## 1. Size Limit

**Rule:** `SKILL.md` two-tier limit:
- **Soft target: ≤100 lines** — design goal; refactor if violated
- **Hard target: ≤110 lines** — over this requires justified exception with re-eval trigger

**Why:** Bloated skills cost tokens on every invocation (full `SKILL.md` is read each time the skill fires). The 10-line buffer between Soft and Hard gives realistic slack for skills that genuinely need a bit more without forcing exception paperwork for trivial overage.

**4-technique decision tree when a skill exceeds 100 lines:**

1. **Cache offload** — move static reference content (taxonomies, templates, IDs, fixed lists) to `.claude/cache/L1-static.md`. Skill reads cache instead of duplicating.
2. **Sub-agent delegation** — extract heavy lifts (multi-file reads, autonomous research, large generation) to an Agent. Skill becomes a thin harness that dispatches the agent and handles interactive parts.
3. **Split** — if the skill does 2 unrelated jobs, split into 2 skills (each ≤100 lines).
4. **Justified exception** — keep over-size with a `re-eval trigger:` field in frontmatter naming a specific re-evaluation condition. No open-ended exceptions.

**Re-eval trigger format:** `re-eval: "Re-evaluate when {specific condition}"` — e.g., `"Re-evaluate after 3 months of stable workflow."`

## 2. Frontmatter Convention

Every `SKILL.md` declares (minimum):

```yaml
---
name: skill-name
description: One-line purpose statement
version: X.Y
model_class: sonnet  # haiku | sonnet | opus — see Model Routing Standard
---
```

Optional fields:
- `updated: YYYY-MM-DD` — bumped on meaningful edits
- `argument-hint: "[ARG=N]"` — shown in slash command UI
- `re-eval: "..."` — required if skill is over-size (see §1)

If `model_class:` is omitted, default = Sonnet.

## 3. Model Routing

See [[Model Routing Standard]] for the full task-class → model-class mapping.

Quick reference:
- **Haiku** = template-driven (capture · classification · scaffolding)
- **Sonnet** = long-context · default
- **Opus** = architecture (decisions, walks) · synthesis (consolidation, weekly-review)

## 4. Sub-agent Delegation Patterns

Use sub-agents when:

| Pattern | When to use | Example |
|---|---|---|
| **Heavy-lift extraction** | Skill is interactive but one phase needs deep autonomous work (multi-file reads, autonomous research) | Interactive harness (Sonnet) dispatches a synthesis agent (Opus) for the heavy phase |
| **Cross-context isolation** | Sub-task produces large output that would bloat parent transcript | Long research run as autonomous sub-agent, returns only the final result |
| **Specialized capability** | Sub-task fits a domain expert agent (Librarian, Explore, general-purpose) | Triage skill dispatches an Inbox Triage agent for the scan/classify pass |
| **Model-class split** | Different phases of one workflow need different models | Skill at Sonnet dispatches Haiku sub-agent for template-fill, then Opus sub-agent for synthesis review |

**Agent invocation patterns:**
- `Agent(subagent_type="X")` — uses agent's default model
- `Agent(subagent_type="X", model="haiku")` — explicit override per-call

**Constraint:** Agents are NOT interactive. They return a single result. Interactive Q&A loops MUST stay in the skill harness.

## 5. Skill Inventory Cap (Pre-Add Gate)

The cap counts **user-invocable SKILLs only** (Agents and pure sub-skill chains don't count):

- **Soft Cap: 20** — actively triage for retire candidates
- **Hard Cap: 25** — cannot exceed without retire-or-justify

**Pre-add gate** (3 questions before creating skill N+1):

1. Can an existing skill extend to cover this?
2. Can a hook / cron / sub-agent / inline CLAUDE.md instruction replace it?
3. If neither — retire one OR justify with a re-eval trigger.

**No open-ended exceptions.** Every justification names a specific re-evaluation condition.

## 6. Skill Retirement

When a skill retires (DROP / CONVERT-to-Agent / fold):

1. **Backup first** — create a tarball of `.claude/skills/` before destructive changes.
2. **Action queue entry** — add to current sprint or your SADHANA-area Project file.
3. **Verify no chains break** — grep skills + CLAUDE.md + hooks for references; update or remove dangling pointers.
4. **Update CLAUDE.md current-count** under `## SMRITI Core` > Skills > Soft/Hard Cap line.
5. **Update Optimization Matrix** next month with new count.

## 7. Authoring Checklist (when creating a new skill)

- [ ] Pre-add gate passed (§5)
- [ ] `SKILL.md` ≤ 100 lines (or `re-eval:` declared per §1)
- [ ] Frontmatter complete: `name · description · version · model_class` (§2)
- [ ] Description is **load-bearing** — concise + searchable (used by retrieval, slash menu)
- [ ] Model class matches task class (§3)
- [ ] Sub-agent delegation considered for heavy lifts (§4)
- [ ] Smoke-tested on a representative invocation
- [ ] Added to inventory count (CLAUDE.md current-count line bumped)

## Audit Cadence

- Monthly (last Sunday): inventory check
- Quarterly: full audit; spawn tune-up Project if drift criteria fire
