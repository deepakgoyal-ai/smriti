# SMRITI — Claude Code Master Context

Auto-loaded every session. Keep lean — every byte costs tokens.

---

## Who I Am

**{{YOUR_NAME}}** — {{YOUR_DESCRIPTION}}

---

## How to Work With Me

- Be **concise**. Lead with the answer.
- **Read before modifying**.
- **Don't over-engineer** — solve what's asked.
- **State assumptions** — if uncertain, ask. Don't guess silently.
- **Surgical changes** — touch only what's needed. Match existing style.

---

## Governing Principles

[[SADHANA]] — your operating principles. Read when a rule is in doubt. Located at `02 - AREAS/SADHANA/SADHANA.md`.

---

## Active Work

| Area | Location |
|------|----------|
| SIDDHI | `02 - AREAS/SIDDHI/` — Long-term goal pursuit |
| SMRITI | AI-powered Second Brain (this vault) |

---

## Vault (IPARAG)

`00 - INBOX` · `01 - PROJECTS` · `02 - AREAS` · `03 - RESOURCES` · `04 - ARCHIVES` · `05 - GALAXY (The Atlas)`

---

## SMRITI Core

**Skills:** `.claude/skills/`. Read skill files when invoked — don't memorize.

**L1 Cache:** `.claude/cache/L1-static.md` — pre-assembled static context (tags, frontmatter, Todoist IDs). **Read this FIRST when executing any skill** instead of reading source files individually.

**Todoist Integration (Optional):** Tasks in Todoist, knowledge in Obsidian.
- IDs: in L1 cache. If IDs show `NOT_CONFIGURED`, skip all Todoist operations silently.
- Task linking: `<!-- tid:TODOIST_TASK_ID -->` in checkboxes
- Skills requiring Todoist: `/task-sync` (required), `/start-my-day`, `/close-my-day`, `/braindump`, `/capture` (optional — degrade gracefully without it)

**Context Rules:**
- YAML frontmatter required on all notes
- Tags from taxonomy in L1 cache only
- Galaxy = permanent atomic knowledge. MOCs = Maps of Content.
- Never scan entire vault. Never reference notes that don't exist.

---

## Session Startup

1. **Check `.claude/states/session-active.md` FIRST** — if `active`, surface immediately:
```
> [!warning] ACTIVE SESSION DETECTED — {task name}
> Last checkpoint: {updated}
> Next step: {next step}
> Say "continue" to resume, or "clear checkpoint" to dismiss.
```
2. **Check `.claude/states/workflow-state.md` for overdue workflows** — compare dates to today:
   - Daily: `close_my_day` missed yesterday (Mon-Fri only)
   - Weekly: `weekly_review` >8 days
   - Monthly: `knowledge_consolidation`, `promote` >35 days
   If any overdue, warn. If none, say nothing.
3. Read state files before acting
