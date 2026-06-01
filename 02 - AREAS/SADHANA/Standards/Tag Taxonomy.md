---
title: Tag Taxonomy
description: "Closed tag set for the vault — Domains · Subtags · Note Types · Status · Topics · Retired Tags. No freeform tags."
created: 2026-04-05
updated: 2026-05-09
tags: [smriti]
---

# Tag Taxonomy

> Single source of truth for all tags in this vault. **Closed set, no freeform tags** — use only what's listed here. Extend per area below.

---

## The Principle

A closed taxonomy is what makes AI retrieval reliable. Every freeform tag you add today becomes a needle you can't find tomorrow. Pick a small, opinionated set and grow it deliberately.

**Tag namespaces used in this vault:**

| Namespace | Purpose | Examples |
|---|---|---|
| Domain | Top-level area of work/life | `#example`, `#smriti`, `#sadhana` |
| `note/*` | What kind of note this is | `#note/atomic`, `#note/daily`, `#note/meeting` |
| `area/*` | Project area pairing | `#area/example`, `#area/work` |
| `project/*` | Specific Project ID | `#project/example-001` |
| `type/*` | Initiative/Task type | `#type/build`, `#type/decision`, `#type/write` |
| `context/*` | Cognitive load required | `#context/deep`, `#context/light` |
| `status/*` | Lifecycle state | `#status/inbox`, `#status/active`, `#status/done` |
| `topic/*` | Cross-cutting subject (use sparingly) | `#topic/ai`, `#topic/python` |

---

## Domains

Top-level tags identifying which area of life/work a note belongs to. **Extend this list to match your areas.**

- `#smriti` — SMRITI system itself (PKM, vault meta) — keep this one
- `#sadhana` — SADHANA area (vault-level OS, governance, infrastructure) — keep this one
- `#example` — Example area for the starter kit (rename to fit your domains)

> **Add your domain tags here** as you create new areas. Keep the list small — broad domains, not micro-topics. Topics belong in `#topic/*`.

---

## Per-Area Subtags (Pattern)

Each domain can have structured subtags. **Pair the subtag with the domain tag.**

```
#{domain}/{subtype}
```

Example for an `#example` domain:
- `#example/note` — general notes in this area
- `#example/meeting` — area-specific meetings
- `#example/decision` — area-specific ADRs
- `#example/digest` — periodic summaries

Add subtags as the area grows. Don't pre-create empty subtags.

---

## Note Types

What kind of note this is. Every note should have exactly one.

- `#note/atomic` — Galaxy permanent notes (one idea, assertion-titled)
- `#note/moc` — Maps of Content (navigational hubs in Galaxy — `MOC - {Topic}.md` files)
- `#note/literature` — Book or article notes with highlights
- `#note/book` — Book metadata and reading notes
- `#note/meeting` — Meeting notes
- `#note/daily` — Daily notes
- `#note/learning` — Learning captures and session notes
- `#note/weekly-review` — Weekly review reflections
- `#note/code-snippet` — Code snippets and examples
- `#note/blog` — Blog post drafts
- `#note/1on1` — 1:1 meeting notes
- `#note/decision` — Decision records (ADRs)
- `#note/runbook` — Operational procedures

---

## Status

Current state of a note in its lifecycle.

- `#status/inbox` — Needs processing
- `#status/active` — In progress
- `#status/done` — Completed
- `#status/archived` — Moved to archives

---

## Topics

Subject matter tags for cross-cutting themes. **Use sparingly** — prefer wikilinks for connections.

- `#topic/pkm` — Personal knowledge management
- `#topic/ai` — Artificial intelligence, LLMs, ML
- `#topic/architecture` — System design and architecture
- `#topic/leadership` — Team leadership and management

> Add new topic tags here as needed. Keep them broad — don't create a tag for every micro-topic.

---

## Retired Tags (Pattern)

When you rename or replace a tag, **don't delete the old one from history** — record the migration here so old notes remain findable.

```
| Old Tag | Replaced By | Notes |
|---------|-------------|-------|
| `old-tag` | `new-tag` | Migrated YYYY-MM-DD; rationale |
```

This table is your vault's tag-rename log. Append rows; never re-use old tags after retirement.

---

## Rules

1. **Closed set** — tags must come from this taxonomy. New tag = update this file first.
2. **Pair domain + subtype** — `#domain/subtype` never alone unless intentional.
3. **One `#note/*` per note** — exactly one note-type tag.
4. **Status is optional** — only add `#status/*` if you actively track lifecycle in queries.
5. **Topics sparingly** — wikilinks beat tags for ideas-to-ideas linking.
6. **Document retirements** — never delete a tag history row; add to Retired Tags instead.
