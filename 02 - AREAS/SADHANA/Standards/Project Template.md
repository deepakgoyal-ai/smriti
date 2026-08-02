---
title: "Project File Template"
description: "Canonical template for Project files in `01 - PROJECTS/{area}/{NNN}-{slug}.md` — locked 18-field frontmatter, MetaBind Quick Edit, simple vs full body shapes."
created: 2026-05-06
updated: 2026-05-10
status: active
tags: [smriti, sadhana/standards, type/template]
---

# Project File Template

> Canonical template for Project files at `01 - PROJECTS/{area}/{NNN}-{slug}.md`. Every Initiative is a Project file (no companion `Initiatives.md`). **Canonical sample:** [[001-example-project]] (`full` complexity demonstration).

---

## File naming

`01 - PROJECTS/{area}/{NNN}-{kebab-slug}.md`

- `{area}` = your area name (e.g., `Example-Area`, `Work`, `Brand`, `Personal`)
- `{NNN}` = three-digit sequential per area; filesystem-derived (`ls 01 - PROJECTS/{area}/` → max prefix + 1)
- `{kebab-slug}` = canonical short slug, kebab-case
- Frontmatter `id: {area}-{NNN}` mirrors filename
- H1 = human-readable title only; no `{area-NNN}:` prefix

If scope shifts and the title evolves, **rename the file** to match. Slug is canonical.

---

## Complexity flag — `simple` vs `full`

Frontmatter `complexity` field controls body structure.

| Flag | Body section | When to use |
|---|---|---|
| `simple` | `## 🔄 Iterations` (Iteration N → Tasks → optional Sub Tasks) | Single concern · holds in one head · no Epic decomposition |
| `full` | `## 📚 Epics` (Epic N → Tasks → optional Sub Tasks) | Multi-Epic phases · design uncertainty · cross-cutting · Sub Tasks needed |

**Promotion path:** if `simple` starts needing Epic decomposition during work, flip `complexity: full` and refactor body to Epic structure. Same file, same id.

---

## Frontmatter (18 fields, locked 2026-05-10)

```yaml
---
id: {area}-{NNN}                # e.g., example-001
title: {Human-readable Initiative title}
description: {One-line summary used in Dataview tables}
complexity: simple              # or `full`
status: triaged                 # 8 values: inbox · triaged · active · blocked · review · parked · done · cancelled
priority: P3                    # P1 / P2 / P3 / P4
effort: 2h                      # 15m / 30m / 1h / 2h / 4h / half-day / full-day
todoist_sync: true              # default true; set false to suppress staging
recurring: false                # true for cadence Initiatives (vault iteration counter)
recurrence:                     # daily / weekly / monthly / quarterly / annual (when recurring: true)
iteration:                      # current iteration number (when recurring: true)
auto_scaffold:                  # true = close-my-day opens the next iteration automatically (no prompt) when the current one completes; false/unset = prompt first (when recurring: true)
nth_weekday:                    # optional "N WD" (e.g. "4 Sat") — snap each roll to the Nth weekday of the target month instead of a drifting fixed date (when recurring: true)
retired:                        # date — set when retiring a recurring Initiative permanently
planned:                        # target start/ship date
completed:                      # date — Todoist is SoT (synced from completed_at)
tags:
  - {area-lower}
  - area/{area-lower}
  - type/{X}                    # design / build / review / fix / decision / research / admin / write / discovery / etc.
  - context/{X}                 # deep / light (optional)
  - project/{area}-{NNN}
created: YYYY-MM-DD
updated: YYYY-MM-DD
legacy:                         # optional — old ID if migrated
---
```

See [[Initiative Index Standard]] §Frontmatter schema for field definitions.

---

## Body structure — common header (both shapes)

```markdown
# {Title}

> {description — short blockquote restating the Initiative}

---

## ⚙️ Quick Edit

> Edit constrained fields below. Changes write back to frontmatter.

| Planning       |                                                                                                                                                                | Sprint           |                                                                                                                          | Schedule      |                           |
| :------------- | :------------------------------------------------------------------------------------------------------------------------------------------------------------- | :--------------- | :----------------------------------------------------------------------------------------------------------------------- | :------------ | :------------------------ |
| **Status**     | `INPUT[inlineSelect(option(inbox), option(triaged), option(active), option(blocked), option(review), option(parked), option(done), option(cancelled)):status]` | **Todoist sync** | `INPUT[toggle:todoist_sync]`                                                                                             | **Planned**   | `INPUT[date:planned]`     |
| **Priority**   | `INPUT[inlineSelect(option(P1), option(P2), option(P3), option(P4)):priority]`                                                                                 | **Recurring**    | `INPUT[toggle:recurring]`                                                                                                | **Completed** | `INPUT[date:completed]`   |
| **Complexity** | `INPUT[inlineSelect(option(simple), option(full)):complexity]`                                                                                                 | **Recurrence**   | `INPUT[inlineSelect(option(daily), option(weekly), option(monthly), option(quarterly), option(annual)):recurrence]`      | **Retired**   | `INPUT[date:retired]`     |
| **Effort**     | `INPUT[inlineSelect(option(15m), option(30m), option(1h), option(2h), option(4h), option(half-day), option(full-day)):effort]`                                 | **Iteration**    | `INPUT[number:iteration]`                                                                                                | —             | —                         |

---

## Goal

One sentence: what "done" looks like.

## Why

The friction or opportunity that triggered this. Who/what surfaced it. Why it matters now. Bullets or prose.

## Acceptance / Definition of Done

> Outcome-level deliverables only — max ~7 items. Don't duplicate Tasks. Use checkboxes for visual progress; per Sync Rules, only Task-level checkboxes under Epics/Iterations sync to Todoist (DoD checkboxes stay vault-only).

- [ ] {outcome 1 — verifiable artifact / decision / state change}
- [ ] {outcome 2}
- [ ] ...

## Dependencies

- **Reads:** {wikilinks to context this Project consumes}
- **Writes:** {what artifacts this Project produces}
- **Blocked by:** {other Project IDs / external triggers — or `—`}
- **Blocks:** {other Project IDs that wait on this — or `—`}
- **Cross-cuts:** {informational cross-refs}

## Risks

- **Risk name:** {risk + mitigation}
- ...

## Open Questions

- {question — to be resolved at sprint pickup or in flight}

---

[ THEN one of the two body shapes below — choose by `complexity` ]
```

---

## Body — `complexity: full` (Epic / Task / Sub Task)

```markdown
## 📚 Epics

> Project complexity: full. Epics are vault-only logical groupings (do NOT sync to Todoist). Tasks under each Epic sync individually with `project/{area}-{NNN}` label.

### Epic 1 — {Epic name}

> [!info] Epic 1 metadata
> **Status:** triaged · **Effort sum:** ~Nh · **Why:** {what this Epic delivers}

**Acceptance:** {what closing this Epic means}.

#### Tasks

- [ ] **T1.1: {Verb-first Task title}**
    - **Priority::** P2
    - **Effort::** 30m
    - **Planned::** YYYY-MM-DD
    - **Completed::** —
    - **Tags::** area/{area} · type/{X} · context/{X} · project/{area}-{NNN}

    **Why:** {context for this Task — why it matters now}

    **Acceptance:** {Task-level done state — concrete}

    **Approach:**
    1. {step 1} (Xm)
    2. {step 2} (Xm)

    - [ ] Sub Task 1.1.1: {name}
        - **Effort::** 15m
        - **Planned::** YYYY-MM-DD
    - [ ] Sub Task 1.1.2: {name}
        - **Effort::** 15m
        - **Planned::** YYYY-MM-DD

- [ ] **T1.2: {Task title}**
    - **Priority::** P2
    - **Effort::** 15m
    - **Planned::** YYYY-MM-DD
    - **Completed::** —
    - **Tags::** area/{area} · type/{X} · project/{area}-{NNN}

    **Why:** ...

    **Acceptance:** ...

---

### Epic 2 — {Epic name}

> [!info] Epic 2 metadata
> **Status:** triaged · **Effort sum:** ~Nh · **Blocked by:** Epic 1 · **Why:** ...

**Acceptance:** ...

#### Tasks

- [ ] **T2.1: ...**
    - **Priority::** P3
    - **Effort::** 1h
    - ...
```

---

## Body — `complexity: simple` (Iterations / Tasks / Sub Tasks)

```markdown
## 🔄 Iterations

> Recurring Initiative — each iteration is a fresh execution. Tasks below the iteration heading apply to THAT iteration only. Closed iterations stay as historical record; new iteration block opens at next recurrence trigger.

### Iteration 1 — {Quarter / Month / etc.} (planned YYYY-MM-DD)

> [!info] Iteration 1 metadata
> **Status:** triaged · **Trigger:** {description} · **Closed:** —

#### Tasks

- [ ] **T1: {Verb-first Task title}**
    - **Priority::** P3
    - **Effort::** 2h
    - **Planned::** YYYY-MM-DD
    - **Completed::** —
    - **Tags::** area/{area} · type/{X} · context/{X} · project/{area}-{NNN}

    **Why:** ...

    **Acceptance:**
    - {bullet 1}
    - {bullet 2}

    **Approach:**
    1. {step 1} (Xm)
    2. {step 2} (Xm)

    **Notes:** *(filled during execution)*

#### Notes (filled at iteration close)

*(empty — fills as iteration progresses; carries learnings + recalibration outcome)*

---

### Iteration 2 — {next iteration} (planned YYYY-MM-DD)

*(opens when Iteration 1 closes + next recurrence trigger fires)*
```

For **non-recurring `simple`** Initiatives (one-shot small Project), use a single `### Iteration 1` block (no future iterations expected) and mark `recurring: false` in frontmatter.

---

## Common footer (both shapes)

```markdown
## Linked

```dataview
LIST FROM ""
WHERE contains(file.outlinks, this.file.link)
LIMIT 10
```

*(Auto-renders backlinks. Empty until other notes link here.)*

## History

- **YYYY-MM-DD:** {event — created / scope changed / Epic added / iteration N closed / status flipped / ...}
```

---

## Hierarchy rules

```
Epic / Task / Sub Task — max 3 levels (full complexity)
─────────────────────────────────────
Epic       vault-only logical grouping (heading + bullet/callout metadata)
           does NOT sync to Todoist
Task       checkbox; syncs to Todoist as parent task with project/{id} label
Sub Task   nested checkbox; syncs to Todoist as child task; ≤4h chunks

Iteration / Task / Sub Task (simple complexity)
─────────────────────────────────────
Iteration  vault-only block per recurrence (current + closed history)
Task       checkbox; syncs as one-shot Todoist task (NOT native recurring)
Sub Task   nested checkbox; ≤4h chunks (rare in simple Initiatives)
```

**Visual conventions:**
- `---` horizontal rule before each `### Epic N` (or `### Iteration N`)
- Epic/Iteration metadata = `> [!info] {Epic N | Iteration N} metadata` callout, single line, fields separated by `·`
- `**Acceptance:**` paragraph BELOW the callout
- `#### Tasks` h4 sub-heading under each Epic/Iteration
- Tasks = `- [ ] **T{N.M}: name**` (no inline metadata on Task title line)
- Task metadata = nested 4-space-indented bullets using **Dataview inline fields** (`- **Priority::** P2`)
- Task body = bold-labeled prose paragraphs (`**Why:**`, `**Acceptance:**`, `**Approach:**`, optional `**Notes:**`, `**Inputs needed:**`, `**References:**`)
- Sub Tasks = nested `- [ ] Sub Task N.M.K: name` with sub-bullets for `**Effort::**` + `**Planned::**`

---

## Task metadata convention (Dataview inline fields)

- **Title verb-first** ("Audit · Decide · Document · Refactor · Ship")
- Inline fields use Dataview `::` syntax — Obsidian Dataview parses these for tables/queries
- Fields: `Priority::` `Effort::` `Planned::` `Completed::` `Tags::`
- Tags namespaced: `area/{area}` · `project/{id}` · `type/{X}` · `context/{X}` · `day/{X}` (optional)

---

## Todoist mapping

```
Vault Project file              Todoist
─────────────────────           ─────────────────────
### Epic N — ...          →     (vault-only — does not sync)
- [ ] **T1.1: ...**       →     [example-001 T1.1] ...      ← parent task, label project/{area}-{NNN}
   - [ ] Sub Task 1.1.1    →      └─ [Sub Task 1.1.1]       ← subtask of Task (inherits Priority + Tags)
```

**Field-level sync** (locked 2026-05-10):

- vault → Todoist: `title` · `description` · `Planned::` (→due_date) · `Priority::` (P1-P4 exact) · `Effort::` (→ label `effort/Nh` + native `duration` minutes) · `Tags::`
- Todoist → vault: `Completed::`
- vault-only (not synced): Why · Acceptance · Approach · Notes · Inputs needed · References

> **Sprint Board lanes** (Inbox · Percolating · Backlog · Planned · Icebox) live per-task in Todoist; Initiative/Task-level `category` field dropped 2026-05-10 as redundant.

Sprint Board project_id: `{{SPRINT_BOARD_PROJECT_ID}}` (set during setup if you opt into Todoist sync).

---

## Optional Task fields

Add when relevant — keep tasks lean otherwise:

- `**Inputs needed:**` — what user input is required mid-Task (collaborative decisions)
- `**References:**` — wikilinks / file paths the task touches
- `**Notes:**` — filled during execution; observations + decisions
- `**Status::**` — only when Task has internal status distinct from checked/unchecked (rare; usually checkbox suffices)
- `[Spike]` prefix on Task title — research-only Task that reduces uncertainty without producing a deliverable

## Deliberate omissions

- Story points — use absolute hours
- RACI — Owner = user by default; surface only for cross-team work
- Burndown / velocity — manual overhead not worth at personal scale

---

## See also

- [[Initiative Index Standard]] — single Project-file surface, frontmatter schema, status + priority vocabulary, Todoist mapping
- [[Todoist Sync Rules]] — vault-wide sync rules
- **Canonical sample:** [[001-example-project]] (`full` complexity demonstration)

## Change log

- **2026-05-10 (v3.2):** Dropped `category` from frontmatter (was redundant — Sprint Board lanes are per-task in Todoist, not per-Initiative). Frontmatter now 18 fields. Quick Edit table loses Category cell; Iteration moves into Sprint column row 4. `Category::` removed from Task metadata convention + sample templates. Field-sync map drops Todoist→vault `category` lane mapping.
- **2026-05-10 (v3.1):** Locked Epic/Task/Sub Task format. `## 📚 Epics` heading. `### Epic N — Name`. `> [!info] Epic N metadata` callout. `#### Tasks` h4 sub-heading. Task metadata as Dataview inline-field bullets (`- **Priority::** P2`) instead of inline annotations. Bold-labeled prose for Why/Acceptance/Approach. Sub Tasks as `Sub Task N.M.K` (full word, dotted index).
- **2026-05-10 (v3):** 18-field frontmatter · MetaBind Quick Edit · `complexity` flag · companion `Initiatives.md` retired
- **2026-05-08 (v2.1):** H1 format clarified
- **2026-05-07 (v2):** filename↔title agreement, visual conventions, Epic-Todoist sync parked, DoD scope rule
- **2026-05-06 (v1):** initial canonical structure
