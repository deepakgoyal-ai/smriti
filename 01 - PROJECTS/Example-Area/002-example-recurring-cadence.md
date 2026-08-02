---
id: example-002
title: "Monthly area review"
description: "Worked example of a recurring cadence Initiative — demonstrates recurring/recurrence/iteration/auto_scaffold/nth_weekday and how cadence-scan surfaces it + cadence-roll advances it."
complexity: simple
status: active
priority: P3
effort: 1h
todoist_sync: false
recurring: true
recurrence: monthly
iteration: 1
auto_scaffold: true
nth_weekday: "4 Sat"
retired:
planned: 2026-06-27
completed:
tags:
  - example
  - area/example
  - type/review
  - project/example-002
created: 2026-05-28
updated: 2026-05-28
legacy:
---

# Monthly area review

> Worked example of a **recurring cadence Initiative** (`recurring: true`). Each iteration = one review cycle. `cadence-scan.sh` surfaces this when `planned <= today`; `/close-my-day` runs `cadence-roll.sh` on iteration completion to advance `planned` by one `recurrence` interval (here: monthly), then — because `auto_scaffold: true` — opens the next iteration automatically. `nth_weekday: "4 Sat"` snaps each roll to the 4th Saturday of the target month instead of a drifting fixed date.

## Goal

Review the area once a month — what shipped, what stalled, what's next — and keep the Initiative Index honest.

## Acceptance / Definition of Done

Per-iteration — each cycle closes when:
- [ ] Initiative Index reconciled (statuses current)
- [ ] Stale/parked items triaged
- [ ] Next month's focus noted

---

## 🔄 Iterations

> Recurring monthly. Each Iteration = one review cycle. Closed iterations stay as historical record; a new block opens on the next recurrence trigger (auto-scaffolded).

### Iteration 1 — June 2026

> [!info] Iteration 1 metadata
> **Status:** active · **Planned::** 2026-06-27 · **Opened:** 2026-05-28

#### Tasks

- [ ] **T1: Reconcile the Initiative Index**
    - **Priority::** P3
    - **Effort::** 30m
    - **Planned::** 2026-06-27
    - **Category::** Planned
    - **Tags::** area/example · type/review · project/example-002

- [ ] **T2: Triage stale + parked items, note next-month focus**
    - **Priority::** P3
    - **Effort::** 30m
    - **Planned::** 2026-06-27
    - **Category::** Planned
    - **Tags::** area/example · type/review · project/example-002

### Iteration template

> Cloned by `/close-my-day` when Iteration N completes and `auto_scaffold: true`. Period label derived from `recurrence` + rolled `planned`.

#### Tasks

- [ ] **T1: Reconcile the Initiative Index**
- [ ] **T2: Triage stale + parked items, note next-month focus**
