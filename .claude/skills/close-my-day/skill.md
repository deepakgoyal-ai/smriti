---
name: close-my-day
description: Evening orchestrator — completion reconciliation, mini-triage, day-specific reviews, Sunday sprint planning
version: 2.0
model_class: sonnet
---

# /close-my-day

## Context Loading
Read `.claude/cache/L1-static.md`. Get today's date + day-of-week. Read today's daily note.

**Canonical week:** Mon → Sun. Friday closes work-week. Sunday is the real weekly boundary.

## Phase 1: Completion reconciliation (every day)
Dispatch `Agent(subagent_type="Task Sync", mode="scan_and_propose")` — Phase 1 pulls completions only (every day). Agent ticks Daily Note + Initiative checkboxes from Todoist truth and stamps `**Completed::**`.

Compute Quest score from today's Daily Note: `Quests: {done}/{total}` + `Bounties: {done}/{total}`.

**Cadence check (all days):** Run `.claude/scripts/cadence-scan.sh --text` and surface any overdue recurring-Initiative cadences (`planned <= today`) as an evening nudge — the roll itself happens in Phase 6 step 4 when the iteration is complete. Complementary to the Phase 6 roll; do not double-count.

## Phase 2: Mini-triage (every day, ~5–10 min)
Walk today's captures:
- Today's daily note `## 📝 Notes` un-routed items
- Meeting notes not yet triaged
- `/braindump` captures since last close

For each item, classify:
- **Ritual / agent or skill invocation** → route to tomorrow's briefing only. **Never** to Quests or Bounties.
- **Real work item** → prompt one of:
  1. **Drop**
  2. **File** to existing Initiative as Task / Sub Task
  3. **Add to tomorrow's Daily Note** — queue for Task Sync agent to mint tid
  4. **Urgent** → flip `todoist_sync: true` + queue for Task Sync agent

**No Todoist writes here.** Only vault edits + queue.

## Phase 3: Evening harvest (weekdays)
1. **Harvest decisions** — Today's session log. Surface decisions captured today; on user approval, append to a decisions log note or area-specific ADR location.
2. **Extract candidates** — Scan `## 📝 Notes` for learnings. For each: `Agent(subagent_type="Galaxy Extractor", source=<daily note>)` → present for approval → write on approval.
3. **Reschedule overdue** — `todoist_task_get` filter `overdue & #Sprint Board`. Suggest dates, confirm.
4. **Daily intention check** — Ask 1–10 rating, write into Daily Intention callout.
5. **EOD summary** — Write `SESSION COMPLETE` callout: completion score, decisions, carry-forward, blockers.

## Phase 4: Friday — work-week close
1. **Auto-Link cascade** — `Agent(subagent_type="Auto-Link", scope="last_7_days")` → receive proposed wikilink edits → present for approval → apply on approval. Bump `last_auto_link` → today in workflow-state.
2. **Weekend Goal cue** — One line: actual vs target hours this week, gap remaining for Sat-Sun.
3. **Sunday handoff callout** — Reminder of what Sunday close will run.

## Phase 5: Saturday extras
1. Study summary (hours, topics, progress vs goal plan)
2. Galaxy prompt (if <5 notes this week)
3. Update goal plan `actual_hours` if user provides

## Phase 6: Sunday — weekly boundary close
1. **Full week summary** — `Agent(subagent_type="Weekly Review", mode="chained")` → receive `campaign_closed_callout` + `threat_radar` + `next_week_focus` + `extract_candidates` → write callouts inline into Sunday daily note. For each `extract_candidate`, dispatch Galaxy Extractor agent + apply approval flow.
2. **Goal plan review** — Walk next iteration end-to-end. Skim next 4 weeks for reshuffles.
3. **Sprint planning phase:**
   - Walk all Project files where `status` ∈ {inbox, triaged}. Assign priority · effort · planned date. Flip selected to `todoist_sync: true`.
   - Carry-forward unfinished Quests/Bounties.
   - Show day-by-day sprint draft. Confirm with user.
   - **Dispatch Task Sync agent** → present proposed pushes + orphans + stale → on approval: apply + stamp tids.
4. **Recurring Initiative cadence roll + advance:**
   - **Detect:** for each `recurring: true` Initiative whose **current iteration completed this session** (all its Tasks checked). *(Keyed off iteration completion, NOT `status: done` — a recurring Initiative is never `done` while active.)*
   - **Roll:** run `.claude/scripts/cadence-roll.sh "<file>"` — rolls `planned` +1 `recurrence` interval (honors optional `nth_weekday` snap) so `cadence-scan` stops re-surfacing it — then bump the `iteration:` frontmatter counter.
   - **Open iteration N+1:**
     - **`auto_scaffold: true` → auto-open (no prompt):** append `### Iteration {N+1} — {period label}` by cloning the file's `### Iteration template` (or the most recent iteration's Task list). Period label from `recurrence` + rolled `planned` (weekly → `Week of {planned}` · monthly → `{Month YYYY}` · quarterly → `Q{n} YYYY`). Set each Task `**Planned::**` to the rolled `planned`; leave tids empty (Task Sync mints them).
     - **else → prompt** `"{Initiative} iteration N+1 due — open it?"` → same append on approve.
   - Sequence the auto-scaffold **before** the step-3 Task Sync apply so new-iteration Tasks land in the push set.
5. **Weekly intentions** — Top 3 for next week → save to Monday's note.

## Phase 6.5: Habit check-in (all days)
Loop over `02 - AREAS/*/Habits/*.md` where `status: active` AND frontmatter carries a `phase_65:` block (schema: [[Habit Template]]). For each, parse the spec, then:

- **CAPTURE today:**
  - `type: number` + `source: frontmatter` → read today's daily-note frontmatter `[capture.key]`. If empty AND `prompt_if_missing: true`, prompt + write it. Emit `low_flag` only if the value is numeric AND `< low_threshold` AND `> 0`.
  - `type: event` + `source: section` → scan today's daily-note `capture.section` for `capture.pattern`. If absent AND `prompt_if_missing: true`, prompt.
- **STREAK:** clamp the window to `min(window_days, today − promoted)`; if clamped `< window_days`, skip the streak check (ramp-up). Else walk back `window_days` daily notes and count consecutive misses per `counts_as_miss`:
  - `empty` = field absent only.
  - `below-threshold` = empty OR non-numeric OR numeric `< low_threshold`.
  - If misses ≥ `window_days`, emit `miss_rule.flag` (substitute `{miss_count}` / `{value}`).
- Wrap each habit in try/except — on a parse failure emit `⚠️ habit-spec parse failure: {title}` and continue.

Surface all flags in a single `> [!warning] **Habit follow-up flags**` callout (silent if none).

## Phase 7: Session log (all days)
Count corrections this session. If corrections > 0 and no relevant feedback memory exists, save one. Write one-liner: `> **SARATHI:** {N} corrections · {outcome}`.

## Phase 8: Workflow state
Update `.claude/states/workflow-state.md`: `last_close_my_day: today` (all days). Sunday: also `last_weekly_review: today`, `last_sprint_planning: today`. Friday: do NOT touch `last_weekly_review`.

## Rules
- All proposed Tasks require approval before vault write.
- Completion is one-way: Todoist → vault.
- Sprint Board project (`{{SPRINT_BOARD_PROJECT_ID}}`) ONLY.
- Read sync rules doc when in doubt.
