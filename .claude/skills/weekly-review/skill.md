---
name: weekly-review
description: Automated weekly review — summarize week, extract learnings, track Galaxy growth, carry forward unfinished items
version: 1.0
---

# /weekly-review — Automated Weekly Review

## Trigger
`/weekly-review` at end of week.

## Steps

### 1. Gather Data
- Read daily notes from this week (`00 - INBOX/Daily Notes/`)
- Read SIDDHI weekly plan if using `/siddhi-session` (`02 - AREAS/SIDDHI/Weekly Plans/`)
- Compute diff stats: `commits` (notes created this week, excl. dailies/templates), `galaxy_new` (Galaxy notes created), `atlas_total` (total in `05 - GALAXY (The Atlas)/`), `week_num` (ISO week)

### 2. Summarize the Week
- **Time & Energy:** study hours (from daily note frontmatter `study_hours`), avg energy/mood
- **SIDDHI:** actual vs target hours, tasks done/total, confidence, topics covered
- **Knowledge:** Galaxy notes created/updated, new wikilinks

### 3. Extract Key Learnings
Scan daily notes (Notes section, captures) for insights. List top 3-5 learnings. Flag Galaxy candidates (suggest `/extract`).

### 4. Identify Carryover
- **Optional (Todoist configured):** Query `todoist_task_get` filter `overdue` + `todoist_completed_tasks_get`. Calculate completion rate.
- **Without Todoist:** Scan daily notes for unchecked `- [ ]` items
- List unfinished goals and deferred items

### 5. Generate Review
Create weekly review note in `00 - INBOX/Daily Notes/` with:
- Week summary callout
- Atlas metrics: Fragments stashed, Notes created, Galaxy notes, Atlas total
- Key learnings
- Carryover items

### 6. Suggest Next Week Focus
Based on gaps, carryover, goal plan — 3 priorities.

### 7. Update State
Update `.claude/states/workflow-state.md`: `last_weekly_review` → today

## Output
Present structured summary. Ask before creating/modifying files.

## Rules
- Only reference current week (Mon-Sun)
- Missing daily notes = note the gap, don't fabricate
- Keep concise — summary, not transcript
- Flag if fewer than 2 Galaxy notes created this week
