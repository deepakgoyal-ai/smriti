---
title: "Model Routing Standard"
description: "Task-class → model-class routing rules for SMRITI skills and agents. Defines the 4 task classes, model assignments, defaults, frontmatter convention, and sub-agent override pattern."
created: 2026-05-16
updated: 2026-05-16
tags: [smriti, sadhana]
---

# Model Routing Standard

> Task-class-based model routing for skills and agents. CLAUDE.md may carry a terse pointer + lookup table; this file is the canonical source.

## Why

Without explicit routing, every skill uses whatever model the current session is on. Routing by task class saves cost (Haiku for template work, Opus only for synthesis) and improves quality (deep work doesn't get downgraded to Sonnet because the session happened to be on Sonnet).

## 4 Task Classes

| Task class | Model | 1-line rationale |
|---|---|---|
| **template-driven** | Haiku | Structured fill · classification · route · scaffolding — speed + cost; no reasoning load (covers braindump-style capture too) |
| **long-context** | Sonnet | Multi-file reads · vault scans · brief generation — token cost matters at scale; Sonnet handles long context well |
| **architecture** | Opus | Decision-making · trade-off analysis · design walks — needs depth; quality over cost |
| **synthesis** | Opus | Cross-domain pattern detection · monthly consolidation · weekly-review — quality of insight > cost; runs infrequently |

**Default (unclassified):** Sonnet.

## Skill Frontmatter Convention

Every `SKILL.md` may declare its model class:

```yaml
---
name: skill-name
description: ...
version: X.Y
model_class: sonnet  # haiku | sonnet | opus
---
```

If `model_class:` is omitted, default = Sonnet.

Values are lowercase (matches Anthropic SDK identifiers + Agent tool `model` parameter).

## Sub-agent Invocation as Model-Selection Vehicle

A skill can invoke a sub-agent at a different model class via the Agent tool:
- `Agent(subagent_type="...", model="haiku")` — explicit override per-call
- `Agent(subagent_type="...")` — inherits the agent definition's model

**Use this when:** one phase of a skill is template-driven (Haiku-fit) but another phase is synthesis (Opus-fit). Split the work via sub-agent dispatch rather than running the whole skill at one model.

**Example pattern:**
- Interactive skill harness runs at Sonnet
- Internally dispatches `Agent(subagent_type="Synthesis Agent", model="opus")` for the heavy phase (multi-day vault scan, cross-domain pattern detection)
- Returns to harness for interactive Q&A loop

## Enforcement

**Today (manual):** Skills declare `model_class:` in frontmatter. The companion agent reads and applies when running the skill (parent session may need explicit `/model` switch first).

**Future (automation):** A pre-skill hook that auto-switches model based on the invoked skill's `model_class:` — TBD.

## Audit Cadence

Quarterly via your Optimization Matrix:
- Track model routing mix (haiku / sonnet / opus %) per month
- Flag if cost drifts +20% MoM
- Re-evaluate any skill whose actual usage doesn't match its declared `model_class:`

## Open Questions

- Architecture-class refinement: should "shallow" architecture work (e.g., 1-line ADR fill) downgrade to Sonnet? Re-evaluate if cost concerns surface.
- Long-context threshold: at what token count does Sonnet → Opus become worth it? Measure during quarterly audits.
