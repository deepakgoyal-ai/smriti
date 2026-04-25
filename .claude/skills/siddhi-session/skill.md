---
name: siddhi-session
description: "SIDDHI session manager — track any long-term goal with structured weekly plans"
version: 1.0
---

# /siddhi-session — Goal Session Manager

> SIDDHI (Sanskrit: achievement, mastery). Track any ambitious long-term goal — learning a skill, career transition, building a product, writing a book.

## Commands
`/siddhi-session start` — begin a session (auto-detects day vs week start)
`/siddhi-session close` — end current session (auto-detects day close vs week close)
`/siddhi-session status` — show current state

---

## 1. Read State (every invocation)

Read `.claude/cache/L1-static.md` for tags and frontmatter standards. Then:

1. Read `02 - AREAS/SIDDHI/CLAUDE.md` → current week number, phase
2. Read `02 - AREAS/SIDDHI/Weekly Plans/Week-{NN}.md` → frontmatter (status, hours, todo counts)
3. List files in `02 - AREAS/SIDDHI/Session Notes/W{NN}/` → count completed days
4. Check if today has a session note → resume vs new
5. Count Galaxy notes with `source` referencing this week's notes → Galaxy count

Build state:
```
state = {
  week: NN,
  phase: "Phase name",
  topic: "Week topic",
  status: "not-started | in-progress | complete",
  target_hours: N,
  actual_hours: N,
  days_completed: N,
  days_total: N,
  today_has_note: bool,
  todo_completed: N,
  todo_total: N,
  galaxy_count: N,
  galaxy_target: 2,
  previous_week_closed: bool
}
```

---

## `/siddhi-session start`

### Decision tree:

```
Is previous week not closed AND current week > 1?
  → WARN: Previous week not closed. Close it now or skip?

Is current week status == "not-started"?
  → WEEK START flow

Does today already have a session note?
  → RESUME flow

Otherwise?
  → DAY START flow
```

### WEEK START flow:
1. Update weekly plan frontmatter: `status: "in-progress"`, `start_date: {today}`
2. Read today's day section from the weekly plan
3. Create session note using template `x Extra/Templates/Tpl-SIDDHI-Session-Note.md`
4. Show:
```
> [!info] WEEK {NN} STARTED
> **Topic:** {topic}
> **Phase:** {phase} | **Target:** {target_hours} hours | **Days:** {days_total}
>
> **Day 1 plan:** {brief summary}
>
> **Note created:** [[{filename}]]
> Run `/siddhi-session close` when done.
```

### DAY START flow:
1. Calculate day number from existing notes + 1
2. Read today's day section from weekly plan
3. Create session note
4. Show:
```
> [!info] DAY {D} STARTED
> **Topic:** {day topic}
> **Note:** [[{filename}]]
> **Week {NN} progress:** Day {D}/{total} · {actual_hours}h/{target_hours}h · Galaxy: {N}/2
>
> Run `/siddhi-session close` when done.
```

### RESUME flow:
1. Read existing note, check which sections are filled vs empty
2. Show:
```
> [!info] RESUMING DAY {D}
> **Note:** [[{filename}]]
> **Sections filled:** {list} · **Empty:** {list}
> **Remaining tasks:** {unchecked items}
>
> Continue working. Run `/siddhi-session close` when done.
```

---

## `/siddhi-session close`

### Decision tree:

```
Is there an open session note for today?
  → Check if Key Insights section has content
    If empty → nudge to capture at least one insight

Are ALL days complete AND galaxy_count >= 2?
  → WEEK CLOSE flow

Are ALL days complete but galaxy missing?
  → PARTIAL WEEK CLOSE

Otherwise?
  → DAY CLOSE flow
```

### DAY CLOSE flow:
1. Ask: **"What did you actually learn/achieve today that you didn't know/have yesterday?"**
2. Fill End-of-Session Synthesis in today's note
3. Count insights captured
4. Check for Galaxy extraction candidates
5. Read today's day checklist from weekly plan → tick completed items
6. Update weekly plan frontmatter: increment `todo_completed`
7. Update today's daily note frontmatter: `study_hours` += session duration
8. Append one-line summary to today's daily note `## Notes`
9. Show:
```
> [!success] DAY {D} CLOSED
> **Insights captured:** {N}
> **Galaxy candidates:** {N}
> **Week progress:** Day {D}/{total} · {todo_completed}/{todo_total} tasks
> **Galaxy this week:** {N}/2 target
```

### WEEK CLOSE flow:
1. Scan all day checklists → find unchecked items
2. For unchecked: ask "Carry to Week {N+1} or mark as skipped?"
3. Update weekly plan frontmatter: `status: "complete"`, `end_date`, `learning_done: true`
4. Fill **Weekly Review** section (ask questions one at a time):
   - "What went well?"
   - "What was challenging?"
   - "Key insight this week?"
   - "Adjustments for next week?"
5. Add entry to `02 - AREAS/SIDDHI/Progress Log.md`
6. Update `02 - AREAS/SIDDHI/CLAUDE.md` → advance current week
7. Show:
```
> [!success] WEEK {NN} CLOSED
> **Status:** Complete | **Hours:** {actual}/{target} | **Confidence:** {N}/5
> **Galaxy:** {count} notes
> **Carried forward:** {items or "None"}
>
> Ready for Week {N+1}? Run `/siddhi-session start`
```

### PARTIAL WEEK CLOSE:
1. Close the day (DAY CLOSE flow)
2. Warn about missing items:
```
> [!warning] WEEK {NN} — ALMOST DONE
> All days complete, but:
> {If galaxy_count < 2: "Galaxy target not met ({N}/2) — run /extract"}
>
> Complete these, then run `/siddhi-session close` again.
```

---

## `/siddhi-session status`

```
> [!info] SIDDHI STATUS
> **Week:** {NN} — {topic}
> **Phase:** {phase}
>
> | Metric | Current | Target |
> |--------|---------|--------|
> | Days | {done}/{total} | — |
> | Hours | {actual} | {target} |
> | Tasks | {done}/{total} | — |
> | Galaxy | {count} | 2 |
>
> **Streak:** {consecutive days with session notes}
```

---

## Key Rules

- **Never skip state read** — always read state before acting
- **One session note per day** — check before creating
- **Day checklist is authoritative** — tick items there, nowhere else
- **Key Insights must have content** — nudge if empty on close (allow override)
- **Ask questions one at a time** during week close review
- **Tags** from L1 cache only
