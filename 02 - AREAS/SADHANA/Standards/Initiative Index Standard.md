---
title: "Initiative Index Standard"
description: "Canonical model for the Initiative Index in every Area Playbook — single Project-file surface, ID + frontmatter schema, status + priority vocabulary, recurring shape, Todoist mapping."
created: 2026-05-06
updated: 2026-05-10
status: active
tags: [smriti, sadhana/standards, type/standard]
---

# Initiative Index Standard

> Canonical model for the Initiative Index in every Area Playbook. Single Project-file surface, no companion `Initiatives.md` files.

---

## The single surface

Every actionable Initiative is a Project file at `01 - PROJECTS/{area}/{NNN}-{slug}.md`. There are no Initiative rows, no `Initiatives.md` companion files, no row-vs-file routing decisions. **Project file or nothing.**

Each Playbook's `## Initiative Index` section renders Open + Closed Initiatives via Dataview queries scoped to `01 - PROJECTS/{area}/`. The Playbook itself stays slim — no embedded tables, no per-Initiative context.

The Index does NOT track:
- Recurring knowledge (Patterns / Runbooks / Galaxy notes — those live in their folders)
- Reference material (architecture specs, MOCs, fix plans — Library section)
- External observations / delegated work (Signal Log section)
- Live execution state (Sprint Board lives in Todoist, not vault)

---

## ID convention

`{area}-{NNN}` — three-digit sequential per area. Examples: `example-001` · `work-014` · `learning-007` · `home-003`.

- Filesystem-derived: next ID = `ls 01 - PROJECTS/{area}/` → max prefix + 1
- **No reuse** — once assigned, never reassigned. If an Initiative is dropped, mark `status: cancelled` and leave the file in place
- ID, filename prefix, and frontmatter `id` field always agree

---

## Frontmatter schema (18 fields)

Locked 2026-05-10. See [[Project Template]] for the canonical block + Quick Edit MetaBind table.

> **2026-05-10:** Dropped `category` field. Sprint Board lanes (Inbox · Percolating · Backlog · Planned · Icebox) live per-task in Todoist; Initiative-level `category` was redundant + confusing.

| Field | Type | Notes |
|---|---|---|
| `id` | text | `{area}-{NNN}` matches filename |
| `title` | text | Human-readable Initiative name |
| `description` | text | One-line summary |
| `complexity` | text | `simple` (no Epics — flat Tasks) · `full` (Epic / Task / Sub Task hierarchy) |
| `status` | text | One of 8 values (below) |
| `priority` | text | `P1` / `P2` / `P3` / `P4` |
| `effort` | text | `15m` / `30m` / `1h` / `2h` / `4h` / `half-day` / `full-day` |
| `todoist_sync` | checkbox | Default `true`. False to suppress Todoist staging for this Initiative |
| `recurring` | checkbox | True for cadence Initiatives (vault tracks iteration count) |
| `recurrence` | text | `daily` / `weekly` / `monthly` / `quarterly` / `annual` (when `recurring: true`) |
| `iteration` | number | Current iteration number (when `recurring: true`) |
| `retired` | date | Set when retiring a recurring Initiative permanently |
| `planned` | date | Target start/ship date |
| `completed` | date | Set on close (Todoist is SoT — synced from `completed_at`) |
| `tags` | list | `{area}` · `area/{area}` · `project/{id}` (extend per Initiative) |
| `created` | date | File creation date |
| `updated` | date | Last meaningful edit |
| `legacy` | text | Optional — old ID if migrated |

---

## Status vocabulary (8 values)

Exact spelling matters — drives Dataview queries and MetaBind dropdowns.

| Status | Meaning |
|---|---|
| `inbox` | Captured, not yet triaged. No effort, no priority. |
| `triaged` | Scored, effort estimated, ready for sprint pickup |
| `active` | In flight — typically in Todoist `Planned` |
| `blocked` | Has a dependency or external trigger pending |
| `review` | Work shipped, awaiting verification before flipping to `done` |
| `parked` | Paused with explicit re-eval trigger captured |
| `done` | Complete + verified |
| `cancelled` | Abandoned post-triage; won't be revisited |

---

## Priority scale (P1-P4)

Same scale across vault Initiatives, Tasks, Sub Tasks, and Todoist (no mapping/loss).

| Priority | Meaning |
|---|---|
| **P1** | Critical · this week · blocking · ship soon |
| **P2** | High · this sprint commitment · scheduled |
| **P3** | Medium · this quarter · default for triaged work |
| **P4** | Low · someday/maybe · icebox-eligible |

Default to P3 when triaging. Tasks/Sub Tasks inherit Priority from parent unless explicitly overridden.

---

## Complexity flag — `simple` vs `full`

Replaces the old "Independent Initiative vs Project" distinction.

| Flag | Shape |
|---|---|
| `simple` | Flat Task list (or Iterations list for recurring). No Epics. Holds in one head. |
| `full` | Epic → Task → Sub Task hierarchy. Multi-phase, design uncertainty, cross-cutting coordination. |

**Promotion path:** if a `simple` Initiative starts needing Sub Tasks during work, flip `complexity: full` and add Epic structure. No file move — same Project file, just gains depth.

---

## Recurring Initiatives

Cadence Initiatives (monthly audits · quarterly reviews · annual assessments) use vault-side iteration tracking. **Not Todoist's native recurring task feature** — each iteration's Tasks may differ.

**Frontmatter:** `recurring: true` · `recurrence: monthly` · `iteration: N`

**Iteration mechanics:**
- Each iteration is its own block under `## 🔄 Iterations` in the Project file (e.g., `### Iteration 3 (2026-Q3)`)
- Tasks in the iteration sync to Todoist as one-shot (NOT recurring) tasks
- When the iteration closes (`status: done`, `completed: YYYY-MM-DD`), Sunday `/close-my-day` detects the next-recurrence trigger and prompts: *"{Initiative} iteration N+1 trigger fired — review last + draft new Tasks"*

**Retiring permanently:** set `recurring: false` + `retired: YYYY-MM-DD` + `status: done`. Past iteration blocks remain as historical record.

---

## File ordering (locked 2026-05-10)

**No mid-sprint re-sorting.** Status changes mid-sprint (especially when moving cards in Todoist) shouldn't trigger vault re-ordering — too much friction.

| When | What |
|---|---|
| Anytime | New Initiatives append in author-order (next sequential ID). No re-sort on status change. |
| **Sunday `/close-my-day`** | Scan for `status: done` or `cancelled` → move them to the end of the Initiative Index Dataview rendering (filesystem position adjusts via filename prefix only if needed for legacy reasons; otherwise rely on Dataview `SORT completed DESC`). |

**Periodic archive:** when a closed Initiative is unlikely to be referenced again, frontmatter `status` stays `done`/`cancelled`; file stays in `01 - PROJECTS/{area}/`. Bulk archive to `04 - ARCHIVES/{area}/Projects/` only when folder grows unwieldy (>100 entries).

---

## Todoist mapping (when staging gate opens)

Per locked schema 2026-05-10. Todoist sync is **optional** — opt in during setup if you want it.

| Vault element | Todoist representation |
|---|---|
| Initiative (Project file) | Vault-only — does NOT sync. Container only. |
| Epic (in `complexity: full` files) | Vault-only — does NOT sync. Logical grouping. |
| Task checkbox in Project file | Single Todoist task in Sprint Board · label `area/{area}` + `project/{id}` |
| Sub Task checkbox | Subtask of parent Task · `≤4h` chunk · inherits Priority + Tags from parent |
| Recurring Initiative iteration's Tasks | One-shot Todoist tasks (NOT native recurring) · iteration tracked vault-side |

**Field-level sync map:**

| Field | Direction | SoT | Todoist representation |
|---|---|---|---|
| `title` (Task content) | vault → Todoist | vault | Task content |
| `description` | vault → Todoist | vault | Task description |
| `planned` (date) | vault → Todoist | vault | Task `due_date` (initial) |
| `completed` (date) | Todoist → vault | **Todoist** | Task `completed_at` |
| `priority` (P1-P4) | vault → Todoist | vault | Task `priority` (1-4, exact) |
| `effort` | vault → Todoist | vault | Label `effort/{Nh}` + native `duration` field (minutes) |
| `tags` | vault → Todoist | vault | Labels (`area/*`, `type/*`, `context/*`, `day/*`, `project/*`) |

> **Sprint Board lanes** (Inbox · Percolating · Backlog · Planned · Icebox) live per-task in Todoist; Initiative-level `category` dropped 2026-05-10 as redundant.

| Why / Acceptance / Approach | vault-only | vault | Not synced — context lives in Project file body |

**Closure rule:** items close in declared sequence. Children close before parents.

**Sprint Board project_id:** `{{SPRINT_BOARD_PROJECT_ID}}` (set during setup if you opt into Todoist sync).

---

## Anti-patterns

- ❌ Embedding Initiative tables in Playbook (use Dataview queries scoped to `01 - PROJECTS/{area}/`)
- ❌ Companion `Initiatives.md` files (retired — every Initiative is a Project file)
- ❌ Reusing IDs (tombstone with `status: cancelled` instead)
- ❌ Mid-sprint re-ordering (only Sunday close moves closed items)
- ❌ Recurring Initiatives as native Todoist recurring tasks (use vault iteration counter; sync as one-shot)
- ❌ Listing reference docs as Initiative files (Library section in Playbook)
- ❌ Listing untriaged observations as Initiative files (Signal Log; promote on 3+ recurrence)

---

## Cross-references

- [[Project Template]] — canonical Project file structure + Quick Edit MetaBind table
- [[Todoist Sync Rules]] — vault-wide Todoist sync rules
- **Canonical sample:** [[001-example-project]]
