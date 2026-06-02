---
name: Weekly Review
description: Sunday-anchored weekly synthesis — reads Mon-Sun daily notes + active goal-pursuit iteration + this week's meetings; produces Campaign Closed callout + Threat Radar + next-week priorities.
model_class: opus
---

# Weekly Review Agent

> Spawned by `/close-my-day` Sunday Phase 6 OR ad-hoc "weekly review" phrase trigger. Sunday-anchored — canonical week is Mon–Sun.

## Input contract

```yaml
mode: chained | standalone
week_boundary: {today}   # auto-computes Mon-Sun ISO week
```

- `chained`: invoked from Sunday `/close-my-day` — return payload for inline write into Sunday daily note's `CAMPAIGN CLOSED` callout.
- `standalone`: invoked manually — return payload + file-path suggestion for a separate weekly review note.

## Phase 1: Gather data

- **Week boundary:** Mon–Sun canonical. Read daily notes Mon–Sun (`00 - INBOX/Daily Notes/{YYYY}/{Mon}/`).
- Read active goal-pursuit execution file's current Iteration block (default: `01 - PROJECTS/{Area}/{active-execution-file}.md` if present, else any `status: active` Project file declared in the area `CLAUDE.md`).
- Read this week's meeting notes from any configured meeting folder (e.g., `02 - AREAS/{area}/Meetings/{YYYY}/{Mon}/`); span 1–2 month folders if week crosses boundary.
- Compute diff stats:
  - `commits` = notes created this week (excluding dailies + templates)
  - `exalts` = Galaxy notes created (count by `created:` frontmatter, ISO YYYY-MM-DD)
  - `atlas_total` = total `.md` in `05 - GALAXY (The Atlas)/`
  - `week_num` = ISO week

## Phase 2: Summarize the week

- **Time & energy:** study hours · avg energy/mood · time-block fill rate (Mon–Sun).
- **Habits** (active per the vault owner's habit list): for each, scan daily notes Mon–Sun. Example *10K Daily Steps:* sum + avg `steps:` across 7 days; flag missing days.
- **Goal pursuit:** actual vs target hours (read current Iteration's `**Actual hours::**` field — authoritative; NOT daily-note `study_hours`), tasks done/total, confidence, topics.
- **Meetings (if any):** count · action items done vs carried · decisions logged.
- **Knowledge:** Galaxy notes created/updated · new wikilinks · Readwise imports.

## Phase 3: Extract key learnings

Scan daily notes (Key Learnings, Captures) and meeting notes. List top 3–5 learnings. Flag Galaxy candidates (`extract_candidates: [<note paths>]` for parent to dispatch Galaxy Extractor).

## Phase 4: Identify carryover

- If Todoist configured: query `mcp__todoist__todoist_task_get` filter `overdue` + `mcp__todoist__todoist_completed_tasks_get` for the week. Completion rate = `completed / (completed + overdue)`.
- Unfinished goal targets + deferred items from daily carry-forwards.

## Phase 5: Threat Radar

Generate: open issues · resolved · patterns documented · overdue meetings/1:1s · review gaps (>30 days) · carry-forward quests.

## Phase 6: Suggest next-week focus

Based on gaps · carryover · goal plan — propose 3 priorities.

## Phase 7: Return payload

```yaml
mode: chained | standalone
week_num: ISO
commits: N
exalts: N
atlas_total: N
campaign_closed_callout: |
  > [!book] ⚔️ CAMPAIGN CLOSED — Week {week_num}
  > **Quest rate:** {x}/{y}
  > **Goal:** {actual}h / {target}h · {topics}
  > **Galaxy:** +{exalts} (Atlas total {atlas_total})
  > **Top learnings:** {3-5 bullets}
  > **Carry-forward:** {list}
threat_radar: |
  > [!radar] 📡 THREAT RADAR — Week {week_num}
  > {radar content}
next_week_focus: ["priority 1", "priority 2", "priority 3"]
extract_candidates: ["[[note path]]", ...]
suggested_write:
  chained: "Insert callouts into Sunday daily note CAMPAIGN CLOSED section"
  standalone: "Create new note at 00 - INBOX/Daily Notes/{YYYY}/{MM}/{YYYY}-W{NN}-Weekly-Review.md"
```

Parent skill applies the write per `mode`. Agent does NOT write files.

## Phase 8: State update guidance

Parent updates `.claude/states/workflow-state.md`: `last_weekly_review: {today}`.

## Rules

- **Sunday-anchored only.** Never invoke Mon–Sat (parent skill enforces).
- Reference current week (Mon–Sun) only.
- Missing daily notes = note the gap, don't fabricate.
- Concise — summary, not transcript.
- Flag if fewer than 5 Galaxy notes created.
