---
title: Frontmatter Standards
description: "Vault-wide YAML frontmatter rules — required fields, per-note-type templates, file naming conventions."
created: 2026-04-05
updated: 2026-05-10
tags: [smriti, sadhana/standards, type/standard]
---

# Frontmatter Standards

> Every `.md` file in this vault should have YAML frontmatter. This makes notes AI-readable, Dataview-queryable, and consistently structured.

---

## Required Minimum Fields (every `.md` file)

**5-field minimum locked 2026-05-09.** Every vault `.md` file must have this in YAML frontmatter — no exceptions inside `00 - INBOX/` (excl. Daily Notes), `01 - PROJECTS/`, `02 - AREAS/`, `03 - RESOURCES/`, `04 - ARCHIVES/`, `05 - GALAXY (The Atlas)/`.

```yaml
---
title: "Human-readable title"
description: "One-line description — load-bearing for AI retrieval, Dataview, Galaxy preview."
created: YYYY-MM-DD
updated: YYYY-MM-DD
tags: [at-least-one-tag-from-taxonomy]
---
```

| Field | Format | Notes |
|-------|--------|-------|
| `title` | String | Descriptive. Galaxy notes use assertion-style titles. Can differ from filename (file = canonical short slug; title = long form). |
| `description` | String (one line) | Why the note exists / what it captures. **AI-load-bearing** — used by retrieval, search, MOC previews. Don't leave empty. |
| `created` | `YYYY-MM-DD` | Set on first save; never changes. |
| `updated` | `YYYY-MM-DD` | Bump on meaningful edits (not typo fixes). |
| `tags` | Array | At least one tag from [[Tag Taxonomy]]. No freeform tags. |

**Hard exclude (no required frontmatter):**
- `00 - INBOX/Daily Notes/*.md` — template-driven; daily-note-specific frontmatter applies
- `*Template*.md` files (Pattern Template, Project Template, etc.) — template content is the placeholder values themselves
- `CLAUDE.md` files — Claude Code reference docs, separate convention
- `README.md` files (rare in vault) — separate convention
- `x Extra/` — vault metadata (non-content)
- `.claude/` internals — non-content

**Backfill action:** vault-wide audit + add missing fields. Tracked as an Initiative in your SADHANA Area Playbook (per [[Initiative Index Standard]]).

> [!info] 5-field minimum vs. 18-field Project schema
> The 5-field rule above is the **vault-wide minimum** for every `.md` file. Project files carry a separate **18-field locked schema** defined in [[Project Template]] and required by the [[Initiative Index Standard]]. See "Project Files" below.

---

## Optional Fields (By Note Type)

### Project Files — 18-field locked schema

> Canonical source: [[Project Template]] (v3.1+, locked 2026-05-10). Per-area folders under `01 - PROJECTS/{your-area}/`.

```yaml
---
id: ""                   # {area}-{NNN}, e.g. example-001
title: ""
description: ""
complexity: ""           # simple | full
status: ""               # inbox | triaged | active | blocked | review | parked | done | cancelled
priority: ""             # P1 | P2 | P3 | P4
effort: ""               # 15m | 30m | 1h | 2h | 4h | half-day | full-day
todoist_sync: true
recurring: false
recurrence: ""           # daily | weekly | monthly | quarterly | annual (when recurring)
iteration:               # number (when recurring)
auto_scaffold:           # true | false — auto-open next iteration on completion (when recurring)
nth_weekday:             # optional "N WD" e.g. "4 Sat" — snap rolls to Nth weekday of month (when recurring)
retired:                 # date
planned:                 # date
completed:               # date
tags: []
created: YYYY-MM-DD
updated: YYYY-MM-DD
legacy: ""               # optional — old ID if migrated
---
```

**Field count: 18 (locked 2026-05-10).**

> [!warning] 2026-05-10 — `category` field dropped
> The `category` field was removed from the Project frontmatter schema (was 19 → now 18). Sprint Board lanes are tracked **per-task in Todoist** (via labels), so an Initiative-level `category` was redundant and rarely maintained.

### Galaxy Notes (`#note/atomic`)

```yaml
---
title: "Assertion-style title"
created: YYYY-MM-DD
updated: YYYY-MM-DD
tags: [note/atomic, domain, topic]
source: "[[Literature Note]]" or "experience"
confidence: high | medium | low
related: ["[[Note 1]]", "[[Note 2]]"]
---
```

### Daily Notes (`#note/daily`)

```yaml
---
tags:
  - note/daily
date: YYYY-MM-DD
day: DayName
---
```

### Meeting Notes (`#note/meeting`)

```yaml
---
tags: [note/meeting]
date: YYYY-MM-DD
attendees: []
---
```

### Book Notes (`#note/book`)

```yaml
---
tag: note/book
title: ""
author: ""
publisher: ""
publish: YYYY-MM-DD
---
```

### Literature Notes (`#note/literature`)

```yaml
---
tags: [note/literature, status/inbox]
title: ""
authors: []
source_type: ""
url: ""
---
```

### ADRs (`#note/decision`)

```yaml
---
adr_num: N
title: ""
date: YYYY-MM-DD
status: proposed | accepted | deprecated
tags:
  - note/decision
---
```

---

## File Naming Conventions

| Type | Pattern | Example |
|------|---------|---------|
| Daily notes | `YYYY-MM-DD.md` | `2026-04-05.md` |
| Dated notes (meetings, briefs) | `YYYY-MM-DD-descriptive-slug.md` | `2026-04-05-api-review-meeting.md` |
| Galaxy notes | `Assertion title.md` | `LLMs are fundamentally non-deterministic.md` |
| Projects | `{NNN}-{kebab-name}.md` | `005-readwise-pipeline.md` |
| MOCs | `MOC - Topic.md` | `MOC - AI Architecture.md` |
| ADRs | `ADR-NNN-Title.md` | `ADR-001-Chose-IPARAG.md` |

---

## Rules

1. **5-field minimum is required** — per "Required Minimum Fields" section above (title · description · created · updated · tags). Hard-excludes listed.
2. **Tags from taxonomy only** — see [[Tag Taxonomy]]. No freeform tags.
3. **Update `updated` field** when making meaningful edits (not typo fixes).
4. **One note type tag** — each content note gets exactly one `note/*` tag.
5. **Dated filenames for temporal content** — meetings, briefs, daily notes.
6. **Descriptive filenames for permanent content** — Galaxy notes, resources, MOCs.
7. **`description` is load-bearing** — don't leave empty. Used by AI retrieval, search, MOC previews, sub-agent context loads.

---

## Change Log

| Date | Change |
|------|--------|
| 2026-05-10 | Project frontmatter schema: dropped `category` field (19 → 18). Sprint Board lanes are per-task in Todoist; Initiative-level category was redundant. Added explicit "Project Files — 18-field locked schema" section pointing to [[Project Template]] v3.1. Removed retired `Initiatives.md` references (companion files retired 2026-05-10 — Initiative Index now lives inside each Area Playbook per [[Initiative Index Standard]]). |
| 2026-05-09 | 5-field minimum locked (title · description · created · updated · tags) with hard-exclude list. |
