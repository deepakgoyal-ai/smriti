---
name: start-my-day
description: "Morning orchestrator — daily note, SIDDHI brief, day-aware guidance"
version: 1.0
---

# /start-my-day

> Morning orchestrator. Creates daily note, generates brief, plans quests.

---

## 1. Load Context

- Read `.claude/cache/L1-static.md` for tags, schedule, Todoist IDs
- Get today's date + day of week
- Determine day type:
  - **Weekday (Mon-Fri):** Full brief
  - **Saturday:** SIDDHI focus
  - **Sunday:** Light brief (drop zone + intentions only)

---

## 2. Vault Stats

- Count `.md` files in `05 - GALAXY (The Atlas)/` → `atlas_count`
- Count `.md` files in `00 - INBOX/` excluding `Daily Notes/` → `fragment_count`

---

## 3. Create Daily Note

**Path:** `00 - INBOX/Daily Notes/{YYYY}/{MMM}/{YYYY-MM-DD}.md`

- If exists → skip to step 4
- If not → create from `x Extra/Templates/Tpl-Daily-Note.md`
- Compute: `yesterday`, `tomorrow`, `dayName`, `fullDate`
- Pick a different Daily Intention quote than yesterday's note

### 3a. Generate Session Log

Read `day_start` and `day_end` from L1 cache (Section 6). Generate hourly rows between those times.

- **Weekdays:** Fill Planned column from L1 cache schedule. Add quest indicators next to relevant blocks.
- **Weekends:** Only fill anchors (`/start-my-day`, `/close-my-day`). Ask: "What's your plan today?"

---

## 4. Pull Todoist Tasks (Optional)

> Skip entirely if Todoist not configured (IDs show `NOT_CONFIGURED`).

- `todoist_task_get` filter `(today | overdue | no date)` — one call
- Classify:
  - **Today:** group by project
  - **Overdue:** group by staleness (Critical >7d, Warning 3-7d, Recent 1-2d)
  - **No date:** count by project
- If overdue/undated exist → include Task Hygiene in brief

---

## 5. SIDDHI Brief (all days except Sunday)

- Read current week from `02 - AREAS/SIDDHI/Weekly Plans/`
- Calculate: actual vs target hours, tasks done vs total
- Flag if behind schedule

---

## 6. Drop Zone Check

- Count `.md` files in `00 - INBOX/` excluding `Daily Notes/`
- 0 → "Drop Zone: Clear"
- \>0 → "Drop Zone: {N} items — run `/triage`"
- Do NOT read file contents

---

## 7. Day-Specific Additions

| Day | Action |
|-----|--------|
| **Mon** | Read most recent weekly review for carry-forwards. Ask: "Top 3 goals this week?" |
| **Wed** | "On track for the week?" |
| **Fri** | Remind `/close-my-day` for weekly summary |
| **Sat** | SIDDHI plan details, session blocks |
| **Sun** | SIDDHI weekly plan review + prompt for weekly intentions |

---

## 8. Generate Brief

```markdown
> [!abstract] MORNING BRIEF — {Day}, {Date}
> **Focus:** {day-specific focus}
> Atlas: {atlas_count} · Drop Zone: {fragment_count}

### SIDDHI
- Week {N}: {X}/{Y} hrs | {Z}/{W} tasks | {status}

### Task Hygiene {omit if none}
- Critical (>7d): {task} ({project}, {N}d overdue)
- Warning (3-7d): {N} tasks
- No date: {N} tasks

### Drop Zone
{0: "Clear" | >0: "{N} items — run /triage"}

### Todoist ({N} due, {N} overdue) {if configured}
{list by project}

### Active Quests
1. {Frog — most important}
2-4. {quests — time-consuming, high-impact}

### Bounties {if any}
5-6. {small jobs (time estimate)}
```

---

## 9. Fill Quests & Bounties

1. If `.claude/states/tomorrow-draft.md` exists:
   - Preserve its Quest/Bounty structure exactly
   - Copy items with `<!-- tid: -->` markers
   - Show "Last night you drafted {N} quests + {M} bounties — still good?"
   - Merge any NEW Todoist tasks (due today, not in draft)
2. If no tomorrow-draft:
   - Classify tasks into **Quests** (up to 4, time-consuming, high-impact) and **Bounties** (up to 6, small jobs 15-30 min)
   - Source from Todoist if configured, or ask user
3. If Todoist configured: update due dates for all tids to today
4. Delete `tomorrow-draft.md` AFTER daily note is fully written
5. Ask user to confirm: "Want to adjust any quest or reorder?"

---

## 10. Update State

- `.claude/states/workflow-state.md`: `last_start_my_day` → today

---

## Rules

- Always read state files before generating brief
- Keep output under 400 words
- Todoist is optional — degrade gracefully without it
