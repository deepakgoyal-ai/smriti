---
name: checkpoint
description: "Save current session context — to session-active.md for 1-2h scratch, OR to Initiative Notes for multi-hour work."
version: 2.0
model_class: sonnet
---

# /checkpoint — Session Saver

## Trigger
`/checkpoint` during multi-step task or before closing terminal.

## Process

### Step 0: Scope Check (gate)
Before writing anything, ask ONCE:

> **Is this a tactical scratch (1-2h continuation) or multi-hour work?**
> - **scratch** → save to `.claude/states/session-active.md` (default; survives terminal close, cleared on completion)
> - **multi-hour** → save context to the relevant Initiative file's `## 📝 Notes` section under a `### Checkpoint YYYY-MM-DD HH:MM` heading; also write a 1-line pointer in `session-active.md` linking to the Initiative

If user picks **multi-hour** but no Initiative exists for the work, propose creating one per the Project Template before checkpointing.

### Step 1: Gather Context
Extract from current conversation: task name, plan (all phases in order), progress (✅ done / 🔄 in-progress / ⬜ pending), exact next step, important context/decisions.

### Step 2: Write State
**If scratch** — overwrite `.claude/states/session-active.md`:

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
- ✅ Phase A — done
- 🔄 Phase B — in progress
- ⬜ Phase C — pending

## Next Step
{Exact action to take on resume}

## Context / Notes
{Decisions, constraints, background that would be lost}
```

**If multi-hour** — append to the relevant Initiative file under `## 📝 Notes`:

```markdown
### Checkpoint YYYY-MM-DD HH:MM — {task name}

**Plan:** A · B · C
**Progress:** ✅ A · 🔄 B · ⬜ C
**Next step:** {exact action}
**Context:** {decisions, constraints, background}
```

Then write a 1-line pointer in `.claude/states/session-active.md`:

```markdown
status: pointer
last_checkpoint: {YYYY-MM-DD HH:MM}
initiative: {NNN}-slug
note: "Multi-hour work — see Initiative ## 📝 Notes for context"
```

### Step 3: Confirm

```
> [!success] ⚡ CHECKPOINT SAVED — {task name}
> `build: checkpointed` · phases committed: {N done}/{N total} · fragments stashed: {N pending}
> **Next:** {exact next step}
> _⚡ State persisted by SARATHI — resume with "continue"_
```

## On Startup
Read `.claude/states/session-active.md`. If `active`, surface:
```
> [!warning] ⚠️ ACTIVE SESSION DETECTED — {task name}
> Last checkpoint: {updated} · Next step: {next step}
> Say "continue" to resume, or "clear checkpoint" to dismiss.
```

## Clearing
When task complete or user says "clear checkpoint": set status to `idle`, clear content.
