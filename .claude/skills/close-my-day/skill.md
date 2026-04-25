---
name: close-my-day
description: "Evening orchestrator — harvest learnings, update state, plan tomorrow"
version: 1.0
---

# /close-my-day

> Evening orchestrator. Harvests the day, syncs tasks, drafts tomorrow.

---

## 1. Load Context

- Read `.claude/cache/L1-static.md` for tags and Todoist IDs
- Read today's daily note
- Determine day type:
  - **Mon-Thu:** Standard close
  - **Friday:** Close + weekly summary
  - **Saturday:** SIDDHI summary
  - **Sunday:** Light close + week preview

---

## 2. Harvest Notes

- Read today's `## Notes` section for uncaptured action items (skip `- [x]`)
- **If Todoist configured:** Create tasks, write back `<!-- tid:TODOIST_TASK_ID -->`
- **If no Todoist:** List action items for manual tracking

---

## 3. Galaxy Candidates

- Scan `## Notes` for learnings, insights, or ideas
- If found, suggest: "These look like Galaxy candidates — run `/extract` on them?"

---

## 4. Todoist Sync (Optional)

> Skip entirely if Todoist not configured.

### 4a. Completion Sync
- Query completed tasks for today
- Sync checkboxes in daily note (`- [ ]` → `- [x]`)
- Calculate scores separately: `Quests: {completed}/{total}` · `Bounties: {completed}/{total}`

### 4b. Reschedule Overdue
- Query overdue tasks
- Suggest reschedule dates, confirm before applying

---

## 5. Draft Tomorrow

Prepare tomorrow's task list:

- **Quests (up to 4):** Time-consuming, high-impact. #1 = Frog.
- **Bounties (up to 6):** Small jobs, 15-30 min each.
- **Carry-Forward:** Items from today that didn't complete.

Show draft to user for approval. Save to `.claude/states/tomorrow-draft.md` with separate `## Quests` and `### Bounties` headers.

---

## 6. Daily Intention Check

Ask: "How did you do on today's intention? Rate 1-10."
Write score into daily note's Daily Intention callout.

---

## 7. Day-Specific Extras

### Friday — Weekly Summary
1. Read Mon-Fri daily notes. Write compact summary:
   - Quest completion rate across the week
   - SIDDHI hours (from daily note frontmatter `study_hours`)
   - Galaxy growth (notes created this week)
   - Carry-forward items
2. Suggest follow-ups:
   ```
   > [!tip] WEEKLY MAINTENANCE
   > Run these separately if needed:
   > - `/weekly-review` — full review with reflections
   ```

### Saturday — SIDDHI Summary
- Hours, topics, progress vs plan
- If <2 Galaxy notes this week → suggest `/extract` targets

### Sunday — Week Preview
- Next week's SIDDHI plan + focus areas
- "Top 3 intentions for next week?"

---

## 8. Update State

- `.claude/states/workflow-state.md`: `last_close_my_day` → today

---

## Output

**Mon-Thu:**
```
> [!check] SESSION CLOSED — {Day}, {Date}
> Quests: {N}/{N} · Bounties: {N}/{N} · Completed: {summary}
> Carrying forward: {list} · Tomorrow: {draft}
```

**Friday:** Above + weekly summary (quest rate, SIDDHI hrs, Galaxy count).

**Saturday:** SIDDHI summary (hours, topics, Galaxy count).

---

## Rules

- Read today's daily note before processing
- Read L1 cache instead of individual context files
- Ask before marking items done
- Friday: suggest weekly skills as follow-ups, don't run inline
- Keep weekday close under 200 words
- Todoist is optional — degrade gracefully without it
