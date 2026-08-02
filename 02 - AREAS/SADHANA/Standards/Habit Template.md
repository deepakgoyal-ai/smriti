---
title: "Habit File Template"
description: "Canonical template for per-habit files in `02 - AREAS/<Area>/Habits/<slug>.md` — frontmatter schema (status + phase_65 capture/miss-rule), body conventions, lifecycle."
created: 2026-06-08
updated: 2026-08-01
status: active
tags: [smriti, sadhana/standards, type/template]
---

# Habit File Template

> Canonical template for habit files at `02 - AREAS/<Area>/Habits/<slug>.md`. Each habit is its own file (frontmatter + Why/Incremental goals/Streak history/Notes). Area Playbook `## Active Habits` and `## Habits Wishlist` are thin Dataview indices over this folder.

---

## File naming

`02 - AREAS/<Area>/Habits/<kebab-slug>.md`

- `<Area>` = one of your Areas (e.g. `Health`, `Career`, `Learning`, or the shipped `Example-Area`)
- `<kebab-slug>` = canonical short slug (e.g., `daily-steps`, `daily-journal`, `weekly-review`)
- No numeric prefix — habit count stays small per area; slug is identifier
- H1 = human-readable title (e.g., `# Daily Steps`)

If a habit is dropped + later resumed under a different shape, create a new file. Don't reuse retired slugs.

---

## Frontmatter schema

### Top-level fields

| Field | Type | Required | Values / format |
|---|---|---|---|
| `title` | string | ✅ | Display title (matches H1) |
| `status` | enum | ✅ | `wishlist` · `active` · `paused` · `retired` |
| `area` | string | ✅ | Owning area (matches folder) |
| `dimension` | int | ⬜ | Optional life-area dimension index, if you track one |
| `phase` | enum | ⬜ | `ramp-up` · `maintenance` — when active |
| `promoted` | date | ⬜ | Date promoted to active (YYYY-MM-DD) |
| `retired` | date | ⬜ | Date retired (when status=retired) |
| `review_cadence` | enum | ✅ | `weekly` · `monthly` · `quarterly` |
| `phase_65` | object | ⬜ | Phase 6.5 spec — see below. Required for daily-cadence active habits; omit otherwise |
| `tags` | list | ✅ | At minimum `[area/<area>, type/habit]` |

### `phase_65:` spec (Phase 6.5 daily check-in)

```yaml
phase_65:
  capture:
    type: number | event           # required — drives the rest
    source: frontmatter | section  # required
    key: <field>                   # source=frontmatter only: daily-note frontmatter field name
    section: "## <heading>"        # source=section only: section anchor
    pattern: "<regex>"             # source=section only: regex for an entry that counts as logged
    prompt_if_missing: true|false  # required — nightly prompt behaviour
    low_threshold: <number>        # number-type only: value below this = same-day low + miss day
    low_flag: "⚠️ ... ({value})"   # number-type only: same-day low flag template
  miss_rule:
    window_days: <int>             # required — consecutive miss days to fire streak flag
    counts_as_miss: empty | below-threshold   # required — what makes a past day a "miss"
    flag: "⚠️ ... ({miss_count})"  # required — streak flag template; supports {miss_count} / {value}
```

**Capture types:**

- **`number`** — quantitative reading (steps count, weight, hours slept). `source: frontmatter` + `key:` reads from today's daily-note frontmatter field. Optional `low_threshold` flags same-day low values **only on numeric values** (a string like `<5000` won't trigger same-day low). `counts_as_miss: below-threshold` treats sub-threshold OR empty OR non-numeric as miss (so an honest `<5000` shorthand still counts toward the streak).
- **`event`** — was-something-logged-today (a decision entry, a journaling line). `source: section` + `pattern:` scans the daily-note section for matching lines. No threshold semantics. `counts_as_miss: empty` only.

**Cadence:** Phase 6.5 is daily-only. Weekly/monthly habits omit `phase_65` and are tracked by the weekly-review agent / monthly consolidate.

**Ramp-up clamping:** Phase 6.5 clamps streak lookback to `min(window_days, today − promoted)`. A newly promoted habit can't fire a 7-day-miss flag on day 1 — it hasn't had a chance. If you resume a paused habit and want a fresh window, update `promoted:` to today.

---

## Body sections

```markdown
# <Habit Title>

## Why
[What this habit serves — the goal or life-area behind it]

## Incremental goals
- [x] / [ ] Ramp-up milestones, maintenance floor, stretch targets

## Streak history
- Longest: <Nd> (<start> → <end>)
- Current: <Nd>
- [optional] Notable breaks + recovery

## Notes / learnings
[Free-form retros, what works, what trips it up]
```

All four sections are conventional but optional in early life. New habit files MUST have `## Why` minimum.

---

## Lifecycle

```
wishlist → active → paused → active → ... → retired
                ↘     ↗
                  (capacity-driven)
```

| Transition | Trigger | Fields to update |
|---|---|---|
| Create as wishlist | Captured from Inbox or planning | `status: wishlist` |
| Promote to active | Capacity opens AND you choose | `status: active` · set `promoted:` · add `phase_65:` if daily |
| Pause | Disruption, retreat, conflicting season | `status: paused` (keep `promoted:` for history) |
| Resume | Re-prioritize | `status: active` |
| Retire | No longer serves the goal, or replaced | `status: retired` · set `retired:` · keep file for history |

Suggested capacity rule: cap `status: active` habits per area (e.g. max 3) so new actives force an explicit pause/retire.

---

## Area Playbook integration

Area Playbook (`02 - AREAS/<Area>/<Area> Playbook.md`) `## Active Habits` and `## Habits Wishlist` sections become Dataview indices:

````markdown
## Active Habits

> Capacity rule: max 3 active. [rest of governance prose stays here]

```dataview
TABLE WITHOUT ID
  link(file.link, title) AS "Habit", status, dimension AS "Dim", promoted, review_cadence AS "Review"
FROM "02 - AREAS/<Area>/Habits"
WHERE status = "active"
SORT promoted ASC
```

## Habits Wishlist

```dataview
TABLE WITHOUT ID
  link(file.link, title) AS "Habit", dimension AS "Dim"
FROM "02 - AREAS/<Area>/Habits"
WHERE status = "wishlist"
```
````

Capacity rule, promotion criteria, and other governance prose stay in the Playbook. Habit content moves to per-habit files.

---

## Canonical example (shipped)

- `02 - AREAS/Example-Area/Habits/daily-steps.md` — `type: number`, frontmatter-keyed (`steps`), `low_threshold` + 2-day streak-break flag. Swap for your own habits.

For an **`event`**-type habit, set `capture.source: section` + `capture.pattern:` and scan a daily-note section instead of a frontmatter field (e.g. "did I log a decision today?").

---

## History

- **2026-08-01:** Genericized + shipped in SMRITI v2.1 "The Automation Release" — file-per-habit shape, `phase_65` daily check-in spec, Phase 6.5 full loop in `/close-my-day`.
