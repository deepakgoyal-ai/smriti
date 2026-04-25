---
name: task-sync
description: "Bi-directional Obsidian ↔ Todoist sync — orphans, completions, stale tasks"
version: 1.0
todoist: required
---

# /task-sync

> **Requires:** Todoist MCP (`@greirson/mcp-todoist`)
>
> Bi-directional sync between vault checkboxes and Todoist tasks.

**Trigger:** Manual. Recommended weekly/monthly.

---

## 1. Load Context

Read `.claude/cache/L1-static.md` for Todoist IDs and sync scope.

> If Todoist IDs show `NOT_CONFIGURED`, abort with: "Todoist not configured. Run setup or edit L1 cache Section 4."

---

## 2. Sync Completions (Todoist → Obsidian)

1. Query `todoist_completed_tasks_get` since last sync (from `.claude/states/task-sync-state.md`, default: 7 days)
2. For each completed ID, grep vault for `<!-- tid:TASK_ID -->`
3. Where found + `- [ ]`, replace with `- [x]`
4. Report: `Completions synced: {N} tasks across {M} files`

---

## 3. Find Orphan Tasks (Obsidian → Todoist)

1. Grep sync folders for `- [ ]` without `<!-- tid:`
2. Exclude: template files, non-actionable placeholders
3. Classify domain from file path (match to your Todoist projects)
4. Show orphans grouped by file with proposed project/section
5. Ask: "Create in Todoist? (all/select/skip)"
6. Create confirmed tasks, write back `<!-- tid:TODOIST_TASK_ID -->`

---

## 4. Detect Stale Tasks (batch approach)

> **DO NOT query Todoist per-task.** Use batch reconciliation.

1. Grep vault for all `<!-- tid:TASK_ID -->` + `- [ ]` — collect all open tracked task IDs
2. Fetch all active tasks from Todoist in ONE call per project
3. Compare vault IDs against active set:
   - **In both** → no action
   - **In vault but not in Todoist** → check if completed → sync. If deleted → flag: "Deleted in Todoist. Remove or recreate?"

---

## 5. Update State

Write to `.claude/states/task-sync-state.md`: `last_sync`, counts.

---

## Output

```
> [!check] TASK SYNC COMPLETE — {Date}
> Completions: {N} across {M} files · Orphans: {N} created · Stale: {N} resolved
> Vault health: {total open} checkboxes, {total tracked} with Todoist IDs
```

---

## Rules

- Never auto-create without user confirmation
- Never modify content beyond checkbox state
- Skip templates and skill definitions
- If >100 orphans on first run, paginate (show 20)
- Batch API calls — never query per-task
