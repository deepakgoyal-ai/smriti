---
name: start-my-day
description: Morning orchestrator — picks today's Quests + Bounties from Sprint Board into Daily Note (no task creation)
version: 2.0
model_class: sonnet
---

# /start-my-day

> **Sync model:** This skill **PICKS** from Sprint Board, never creates Todoist tasks. All task creation gates through Task Sync agent (auto-runs Sunday `/close-my-day` Phase 6).

## Context Loading
Read `.claude/cache/L1-static.md` for tags, theme, Todoist IDs, weekday schedule.

## Phase 0: Atlas + Yesterday Stats (all days)
1. Count `.md` in `05 - GALAXY (The Atlas)/` → `atlas_count`
2. Count `.md` in `00 - INBOX/` excluding `Daily Notes/` and `0 -*` files → `fragment_count`
3. Read yesterday's `.claude/states/usage/YYYY-MM-DD.json` → `yesterday_tokens`, `yesterday_cost`

## Phase 1: Detect Context
- Today's date + day of week
- **Weekday (Mon-Fri):** Full Work + Goal brief
- **Saturday:** Goal focus (skip Work)
- **Sunday:** Light brief + heads-up: "Sunday `/close-my-day` runs sprint planning + auto Task Sync agent (~1h)."

## Phase 2: Overdue close-my-day check (Mon-Fri)
Read `.claude/states/workflow-state.md`. If `last_close_my_day` < yesterday (Mon→Fri; on Mon compare vs Fri), surface:
```
> [!warning] ⏰ Missed close-my-day — last ran {date}. Completion sync + mini-triage are stale.
```

## Phase 2.5: Monthly synthesis trigger (all days)
Read `.claude/states/workflow-state.md` `last_knowledge_consolidation`.
- If `—` (never run) OR `>30 days` ago: queue surfacing in Phase 7 brief as `### 📊 Monthly Synthesis Due` callout: `{N} days since last run · Run /consolidate today (deep block ideal).`
- If `25–30 days` ago: silent prep.
- If `<25 days` ago: silent.

## Phase 2.6: Cadence scan (all days)
Run `.claude/scripts/cadence-scan.sh` inline (self-locating, no prep/cron dependency). It surfaces recurring Initiatives where `planned <= today`. If `count > 0`, cache the `overdue` list for the Phase 7 `### ⏱️ Cadences Due` section. Complementary to Phase 2.5 (monthly synthesis) — cadences are per-Initiative, synthesis is the knowledge pipeline; no double-surface. Silent if `count = 0`.

## Phase 3: Daily Note (all days)
- Path: `00 - INBOX/Daily Notes/{YYYY}/{MM-MMM}/{YYYY-MM-DD}.md`
- If exists, skip to Phase 4
- Else create from `x Extra/Templates/Tpl-Daily-Note.md`
- **No checkboxes** in Mission Briefing / Schedule / Notes / Reflection
- **Daily intention quote:** rotate — read prior day to avoid repeat

## Phase 4: Read Sprint Board → Pick Today's Work
1. `todoist_task_get` filter: project_id `{{SPRINT_BOARD_PROJECT_ID}}`, section `Planned`, label `day/{today-name}` OR due_date today
2. Classify each task:
   - **Quest:** `effort/` label ≥ 1h OR `type/quest` label OR high-impact (P1/P2)
   - **Bounty:** `effort/` label ≤ 30m OR `type/bounty` label
3. Cap Quests at **4**; Bounties no cap
4. Each picked task already has a tid — copy into Daily Note checkbox

## Phase 5: Populate Daily Note Quests + Bounties
```markdown
## Quests
- [ ] **{Quest title}** <!-- tid:{shared with Sprint Board} -->

## Bounties
- [ ] **{Bounty title}** <!-- tid:... -->
```
- Tids are **copied**, not created.
- **Never** call `todoist_task_create` from this skill.
- **Never** add agent/skill invocations or ritual items to Quests or Bounties — they belong in the MORNING BRIEF only (Phase 6 day-specific subsections).

## Phase 6: Mission Brief + Day-Specific Additions
**Goal brief (all days except Sun):** Read your active goal execution file. Find the latest active iteration. Surface current topic + task title + acceptance + approach. If most recent iteration is closed and no successor opened, surface next planned topic and prompt to start it.

**Day-specific:**
- **Mon:** Pull last 2 weekly closes from Sunday daily notes. Surface as `### 📜 Recent Weekly Closes` (3-5 bullets each). Flag any week with no formal close. Auto-Link + Librarian cascade recovery check → surface as `### ⏰ Cascade recovery` — **not as a Bounty**.
- **Tue/Wed/Thu:** Midweek check + close-pressure.
- **Fri:** Add `### 🗓️ Friday Close` subsection: `Auto-Link agent → Librarian agent` — **not as Bounties**.
- **Sat:** Goal study focus.
- **Sun:** Light brief; flag Sunday `/close-my-day` runs sprint planning + auto Task Sync agent.

## Phase 7: Generate Brief
```markdown
> [!abstract] ⚡ MORNING BRIEF — {Day}, {Date}
> **Mission:** {focus} · Atlas: {atlas_count} · Drop Zone: {fragment_count} · Yesterday: {tokens}/{$cost}

### 🎯 Goal — Iteration {N} / Topic {T}
- {If active: Current Task · Acceptance (1-line) · Approach (1-line)}
- {If closed: "Topic {T} closed {date}. Next: {T+1} ({status}). Run start-topic."}

### 📦 Drop Zone
{if 0: "Clear ✓"}{if >0: "{N} items — run `/triage`"}

### 📜 Recent Weekly Closes (Mon only)
{summary or "⚠️ no formal weekly review (gap)"}

### 📊 Monthly Synthesis Due (only if Phase 2.5 queued)
{N} days since last run · Run /consolidate today (deep block ideal).

### ⏱️ Cadences Due (only if Phase 2.6 found any)
{for each overdue cadence: `⏱️ **{id}** — {title} · {recurrence} · {days_over}d overdue` · tail: if `auto_scaffold` → "opens on next close"; else → "open/run manually"}

### ⚔️ Quests ({N}/4)
{list with effort tags}

### Bounties
{list}
```

## Phase 8: Update State
- `.claude/states/workflow-state.md`: `last_start_my_day` → today

## Rules
- **PICK ONLY** — no Todoist task creation. Sprint Board is pre-populated by Sunday `/close-my-day`.
- **Tids copied, never minted** — all tids originate from Task Sync agent.
- **No checkbox marking** — completions flow Todoist → vault via `/close-my-day`.
- Keep brief under 400 words.
