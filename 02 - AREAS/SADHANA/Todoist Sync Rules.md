---
title: Todoist Sync Rules
type: governance
status: canonical
version: 2.0
created: 2026-05-03
updated: 2026-05-29
related:
  - "[[SADHANA]]"
  - "[[Project Template]]"
  - "[[Initiative Index Standard]]"
tags:
  - smriti
  - status/active
description: "v2.0 canonical sync rules between vault Project files and Todoist Sprint Board. Tid-linked, single-agent creation gate, strict per-folder matrix. Optional — every skill works without Todoist."
---

# Todoist Sync Rules

> [!info] Optional integration
> Todoist sync is **opt-in**. Without it, every SMRITI skill works — captures land in Project files, completions are ticked in the vault. With it, you get a phone-friendly task surface (Sprint Board) plus completion-driven vault updates.
>
> **Setup:** Run `setup.sh` and answer `y` when prompted for Todoist. Provide your Sprint Board project ID + 5 section IDs (find them in the Todoist app — open the Sprint Board project, then each section, and copy the ID from the URL).

---

## 1. Core mental model

Vault and Todoist split ownership cleanly. Each side is the **Source of Truth (SoT)** for what it owns; the other side mirrors.

| Vault is SoT for | Todoist is SoT for |
|---|---|
| Project file structure (Epics · Tasks · Sub Tasks) | Task open/closed state (completion) |
| Task title · description · priority · effort · tags · planned date | Sprint Board lane assignment (per-task — `Category::` field) |
| `completed` field on Tasks (written by Task Sync agent from Todoist truth) | — |

**Linking primitive:** every synced vault checkbox carries an HTML-comment **tid** of the form `<!-- tid:abc123 -->`. The tid is the only join key; titles can change freely on either side.

**Project scope:**

- Sprint Board project_id = `{{SPRINT_BOARD_PROJECT_ID}}` — the only project this sync touches.
- All other Todoist projects (Personal, Work, etc.) are **OFF-LIMITS** — never read, never write.

---

## 2. Linking format

### Vault checkbox

```markdown
- [ ] **T1.1: Backfill review anchor** <!-- tid:abc123 -->
```

- The bolded label follows [[Project Template]] (Epic/Task/Sub Task numbering).
- The tid comment is appended at end of line by Task Sync agent on first creation. **Do not hand-edit tids.**

### Todoist task

- **Title:** prefixed — `[{project-id} {task-id}] {clean task name}`. Examples: `[work-046 T1.1] Backfill review anchor` · `[personal-002 ST3.1.1] Walk task taxonomy`. Sub Tasks use `ST{N.M.K}` form.
- **Description:** `Source: [[file]] · {one-line context}` (vault is SoT — see §17).
- **Labels:** `area/{area}` · `type/{X}` · `project/{id}` · `effort/{Nh}`. Optional: `context/{X}`, `day/{X}`.
- **Priority:** P1–P4 mirror of vault (1:1).

The tid HTML comment remains the primary link key — title prefix is for human scannability only. Lookup is O(1) via tid, so titles, labels, and even Epic placement may shift in the vault without breaking the link.

---

## 3. Sync triggers

Only **one agent** auto-creates Todoist tasks from vault content:

| Trigger | What happens |
|---|---|
| **Sunday `/close-my-day` Phase 6** | Dispatches Task Sync agent end-to-end: pushes new vault Tasks → Todoist, pulls completions back, surfaces orphans + stale tasks. |
| Manual "sync now" phrase trigger | Same logic, used ad-hoc when an urgent item must reach Todoist before next Sunday. Dispatches Task Sync agent. |

**All other skills are capture-only into the vault.** `/braindump`, `/triage`, `/checkpoint`, etc. write to Project files (or staging notes); none of them reach into Todoist directly.

**Mid-week mini-triage** runs at every `/close-my-day` (Mon–Sat, ~5–10 min). It routes the day's captures into the right home but does **not** create Todoist tasks unless you explicitly upgrade an item to "urgent" and dispatch Task Sync agent ("sync now").

---

## 4. Per-folder / file sync matrix

| Path / pattern | Sync? | What syncs | Notes |
|---|---|---|---|
| `01 - PROJECTS/{area}/*.md` | **Yes** (per-file flag) | Tasks + Sub Tasks under `## 📚 Epics` or `## 🔄 Iterations` | Requires `todoist_sync: true` in frontmatter. See §10 for skip rules. |
| `00 - INBOX/Daily Notes/{date}.md` | **Yes** | Quests + Bounties checkboxes only | Sync ALL of these. Today's commitment, populated by `/start-my-day` from Sprint Board picks (shared tids). |
| All other vault folders | **No** | — | See exclusion list below. |

**Hard exclude (no checkboxes, no sync):**

- Playbook cadence sections · Reference docs · Areas root files
- `03 - RESOURCES/` · `04 - ARCHIVES/` · `05 - GALAXY (The Atlas)/` · `x Extra/`
- `.claude/states/` · `.claude/memory/` · `.claude/skills/` · `.claude/agents/` · `.claude/cache/`
- All `CLAUDE.md` files
- Vault root `.md` files (governance/orientation)

---

## 5. Recurring Initiative model

Cadence work belongs in a single recurring Project file (NOT a per-iteration file tree).

**Frontmatter:**

- `complexity: simple`
- `recurring: true`
- `recurrence: weekly | monthly | quarterly | annual`
- `iteration: N` (current iteration)

**Structure inside the file:**

```markdown
### Iteration N — {label} — {Mon–Sun dates}
- [ ] **T1: {task 1}** <!-- tid:... -->
- [ ] **T2: {task 2}** <!-- tid:... -->
...
```

- Each Iteration = a small Task set (one per day for weekly, or one per discrete commitment for monthly).
- Closed Iteration blocks remain in the same file (history in place).
- After ~50 iterations, archive the whole file to a sister archive file.

**Trigger sequence (§12 expanded):**

1. Iteration N closes — frontmatter goes to `status: done`, `completed: YYYY-MM-DD`.
2. Sunday `/close-my-day` calculates the next-recurrence date from `recurrence:`.
3. On trigger, you're prompted: *"{Initiative} iteration N+1 trigger fired — open it?"*
4. On approve, the system appends a new `### Iteration N+1` block, bumps `iteration:`, flips `status:` back to `triaged`, and scaffolds Tasks for review.

---

## 6. Capture flow + mini-triage

Captures during deep work do **not** create Todoist tasks. They land in **Project files** as new Tasks (or staging sections inside the relevant Initiative).

- `.claude/states/` files are **1–2h scratch only** — never the home for multi-day work.
- Captures from `/braindump`, `/triage`, etc. route to vault per each skill's routing logic.

**`/close-my-day` mini-triage** routes today's captures with four options per item:

1. **Drop**
2. **File** to an existing Initiative (as a Task or Sub Task)
3. **Add to tomorrow's Daily Note** as a Quest or Bounty
4. **Urgent** → dispatch Task Sync agent ("sync now") to push to Todoist immediately

---

## 7. Daily Note Quest / Bounty linkage

Daily Notes contain **only** Quests + Bounties checkboxes — no other surfaces, no other lists.

- Each Quest / Bounty checkbox is a **pointer** to a Task in a Project file via a **shared tid**.
- `/start-my-day` populates the Daily Note from Sprint Board picks; it copies the existing tid into the Daily Note checkbox so vault, Daily Note, and Todoist all share one identity.
- Daily Note checkboxes represent **today's committed work**, not orphans needing triage.

---

## 8. Completion flow (Todoist SoT, single direction)

Completion always originates in Todoist. You **never** tick vault checkboxes by hand.

1. You mark the task complete in Todoist (mobile, web, or `mcp__todoist__todoist_task_close`).
2. `/close-my-day` Phase 1 dispatches Task Sync agent (or manual "sync now") to pull the list of tasks completed since last run.
3. For each completed task, the agent greps the vault for the matching tid and:
   - Ticks the Daily Note checkbox.
   - Ticks the Project file Task / Sub Task.
   - Writes `**Completed::** YYYY-MM-DD` on the Project Task body (Dataview field).
4. If the closed Task is the last open Task in its Project file, the agent updates the Project frontmatter `completed: YYYY-MM-DD`.

---

## 9. Blocked task handling

Three levels of blocking, with explicit signals only — no auto-dependency resolution.

| Level | Signal | Effect |
|---|---|---|
| **Project-level** | Project file frontmatter `status: blocked` | ALL Tasks under the Project skip sync (whole Project gated) |
| **Task-level** | Add `**Status::** blocked` Dataview field on the Task | That Task (and its Sub Tasks) skip sync. The `Status` field is **vault-only** — it gates sync but is not synced itself |
| Informational | Inline `**Blocked by:** ...` in Task body | Pure prose; does not affect sync |

Sub Tasks may carry `**Status::** blocked` independently of their parent Task. There is no automatic dependency walker — explicit `**Status::** blocked` is the only signal the agent respects.

---

## 10. TBD / placeholder skip rules

A Task is **skipped** by Task Sync agent when any of these hold:

- Title contains `TBD`, `*(fill at triage)*`, or any `*(fill at ...)*` placeholder.
- Task body is empty.
- Parent Project file has `status: inbox` (still being shaped) — no Tasks sync regardless of the per-file flag.

These items remain in the vault as drafts and pick up sync automatically once the placeholder is filled or status flips out of `inbox`.

---

## 11. New Task approval gate

SARATHI is the active editor of Project files. It proposes new Tasks during sessions or when a spike completes.

**Always present, never auto-write to Todoist:**

> "3 new Tasks proposed — approve / edit / drop?"

On approve: SARATHI writes the Tasks to the Project file. The next Task Sync agent run (Sunday auto, or manual "sync now") creates the corresponding Todoist tasks and stamps tids.

Manual Task creation by you directly in the Project file is fine — same approval gate applies on the next sync.

---

## 12. Orphan Todoist tasks

An "orphan" is a Sprint Board task that has no matching tid anywhere in the vault — typically created in the Todoist app on phone, mid-meeting, etc.

- `/close-my-day` Sunday detects orphans by diffing Sprint Board task IDs against vault tids.
- SARATHI **always surfaces** orphans for routing. Never auto-routes:
  > "3 orphans — file to Initiative / create new Initiative / drop?"

---

## 13. Stale Todoist tasks

A "stale" task is one in the Sprint Board for **>14 days, not started**.

- Weekly Review agent (Sunday, dispatched from `/close-my-day` Phase 6) surfaces stale tasks.
- Per-task options: **complete** · **drop** · **push to next sprint** (move lane in Todoist).
- The vault catches up on the next `/close-my-day` sync — no separate vault edit needed.

---

## 14. Project file rename / ID change

- **IDs never change** — there is a no-reuse rule (per [[Initiative Index Standard]]).
- **Slug renames** do not change the ID; tids are unaffected.
- **File renames** change only the filename and slug; the Initiative ID stays the same.
- No special handling required by the sync layer.

---

## 15. Sprint Board section IDs

The 5 canonical Sprint Board sections (matching the `Category::` field in §17):

| Section | ID |
|---------|-----|
| Inbox | `{{SPRINT_BOARD_INBOX_ID}}` |
| Percolating | `{{SPRINT_BOARD_PERCOLATING_ID}}` |
| Backlog | `{{SPRINT_BOARD_BACKLOG_ID}}` |
| Planned | `{{SPRINT_BOARD_PLANNED_ID}}` |
| Icebox | `{{SPRINT_BOARD_ICEBOX_ID}}` |

Placeholders are substituted by `setup.sh` if you opt into Todoist. Without Todoist, the `Category::` field is still useful (vault-only sprint tracking via Dataview queries).

---

## 16. Skill + agent responsibilities

| Component | Responsibility |
|---|---|
| Task Sync agent | Bi-directional Project ↔ Todoist sync. Auto-dispatched as part of Sunday `/close-my-day` Phase 6; manual "sync now" phrase trigger. |
| `/start-my-day` | **Picks** from Sprint Board into today's Daily Note (Quests + Bounties). Does **not** create tasks. |
| `/close-my-day` | Completion reconciliation · mini-triage · Sunday: sprint planning + auto sync + orphan/stale surfacing. |
| Weekly Review agent | Stale task surfacing · weekly metrics (Sunday dispatch). |
| All other skills (`/braindump`, `/triage`, `/checkpoint`, `/consolidate`) | **Capture-only** into vault Project files. Never write to Todoist directly. |

---

## 17. Field-level sync map

| Vault field | Direction | SoT | Todoist representation |
|---|---|---|---|
| Task title | vault → Todoist | vault | Task content prefixed `[{project-id} {task-id}]` for scannability |
| Task description | vault → Todoist | vault | Task description |
| Priority (P1–P4) | vault → Todoist | vault | Task priority (1–4, exact match) |
| Effort | vault → Todoist | vault | Label `effort/{Nh}` + native `duration` minutes |
| Planned date | vault → Todoist | vault | Task `due_date` (initial) |
| Tags | vault → Todoist | vault | Labels (`area/*`, `type/*`, `context/*`, `day/*`, `project/*`) |
| Completed date | Todoist → vault | **Todoist** | Agent writes `**Completed::**` field from `completed_at` |
| Sprint Board lane | vault → Todoist | **vault** | Per-Task `**Category::**` field maps directly to Sprint Board section name (Inbox · Percolating · Backlog · Planned · Icebox). Task Sync agent resolves section_id at sync time. |
| Status (inbox · triaged · active · blocked · parked · done) | vault-only | vault | Not synced |
| Why · Acceptance · Approach | vault-only | vault | Not synced |

### Sprint Board lane — Category mapping

Each Project Task carries a `**Category::**` field in its inline metadata block. The string value MUST exactly match a Sprint Board section name. Task Sync agent reads `Category::` on every scan and pushes the task to that section (initial create + subsequent moves).

| Vault `Category::` | Sprint Board section | Use when |
|---|---|---|
| `Inbox` | Inbox | Captured, not yet triaged |
| `Percolating` | Percolating | Unclear long-term problem — needs design discussion before scoping |
| `Backlog` | Backlog | Triaged + scoped, not yet committed to a sprint |
| `Planned` | Planned | Committed to current sprint window |
| `Icebox` | Icebox | Deliberately deferred indefinitely (still valid, just not now) |

**Default rule (when `Category::` is blank or missing):**

| Condition | Default `Category::` |
|---|---|
| `Planned::` has a date | `Planned` |
| `Planned::` is `—` (empty) | `Backlog` |

Task Sync agent MUST apply this default at create time and write the resolved value back to the vault. Never leave `Category::` blank after sync.

**Drag-in-Todoist is drift.** If you move a card between sections directly in Todoist, the next Task Sync scan surfaces it — vault `Category::` is SoT. Either update vault to match, or revert the drag.

### Effort dual-sync detail

Vault `effort: Nh` writes to **both** Todoist surfaces simultaneously (no choice between them):

| Vault | Todoist label | Todoist `duration` |
|---|---|---|
| 15m | `effort/15m` | 15 min |
| 30m | `effort/30m` | 30 min |
| 1h | `effort/1h` | 60 min |
| 2h | `effort/2h` | 120 min |
| 4h | `effort/4h` | 240 min |
| half-day | `effort/half-day` | 240 min |
| full-day | `effort/full-day` | 480 min |

Label = filterable. Duration = numeric (Todoist Calendar uses it).

### Title format convention (vault side)

```
{Verb} {object} — {sub-detail}
```

Verb-first for scannability (Restructure, Build, Review, Draft, Plan, Fix, Run, Schedule). Bolded with the Epic/Task identifier per [[Project Template]].
