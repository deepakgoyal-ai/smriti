---
name: checkpoint
description: "Save current session context to session-active.md so it survives terminal close."
version: 1.0
---

# /checkpoint — Session Saver

## Trigger
`/checkpoint` during multi-step task or before closing terminal.

## Process

### Step 1: Gather Context
Extract from current conversation: task name, plan (all phases in order), progress (done / in-progress / pending), exact next step, important context/decisions.

### Step 2: Write State
Overwrite `.claude/states/session-active.md`:

```markdown
---
name: session-active
description: Tracks in-progress work across sessions. Written by /checkpoint, read on startup.
updated: {YYYY-MM-DD HH:MM}
last_closed: —
---

# Active Session State

## Status
`active` — {task name}

## Current Task
{1-line description}

## Plan
- Phase A — {name}: {description}
- Phase B — {name}: {description}

## Progress
- [x] Phase A — done
- [ ] Phase B — in progress
- [ ] Phase C — pending

## Next Step
{Exact action to take on resume}

## Context / Notes
{Decisions, constraints, background that would be lost}
```

### Step 3: Confirm

```
> [!success] CHECKPOINT SAVED — {task name}
> Phases committed: {N done}/{N total} · Pending: {N}
> **Next:** {exact next step}
```

## On Startup
Read `.claude/states/session-active.md`. If `active`, surface:
```
> [!warning] ACTIVE SESSION DETECTED — {task name}
> Last checkpoint: {updated} · Next step: {next step}
> Say "continue" to resume, or "clear checkpoint" to dismiss.
```

## Clearing
When task complete or user says "clear checkpoint": set status to `idle`, clear content.
