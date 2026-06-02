---
name: braindump
description: Capture raw thoughts, classify, extract action items, file correctly
version: 2.0
model_class: haiku
---

# /braindump — Raw Thought Capture

> Capture-only. See L1 cache §5 + §6 for sync rules.

## Trigger
`/braindump` + raw text or topic.

## Process

### Phase 1: Capture
Save raw input to `00 - INBOX/YYYY-MM-DD-braindump-{slug}.md`. Preserve original in blockquote.

### Phase 2: Classify
- Domain: work | ai-architect | personal | smriti | brand
- Type: idea | task | question | insight | reference
- Energy: high | medium | low — Urgency: now | soon | someday

### Phase 3: Structure
- Add YAML frontmatter with classification metadata
- Extract action items as checkboxes (no tids — Task Sync agent stamps later)
- Create `[[wikilinks]]` for key concepts

### Phase 4: Connect
- Search vault for related notes, suggest 3-5 connections
- If Atlas-ready, propose dispatching Galaxy Extractor agent

### Phase 5: Route
Propose destination folder. Ask confirmation before moving.

### Phase 6: Action Item Disposition (capture-only)
If action items extracted, surface for routing — do NOT create Todoist tasks here:
1. Present list with proposed disposition per item:
   - **File** to an existing Initiative under `01 - PROJECTS/{area}/`
   - **Hold** in this braindump (will surface at next `/close-my-day` mini-triage)
   - **Drop** if not actionable
2. On approval, write checkboxes to chosen Initiative file's Epics section per the Project Template; otherwise leave in braindump body.
3. **Never** call `mcp__todoist__todoist_task_create`. Tids are stamped by Task Sync agent on its next run.
4. If item is genuinely urgent, tell user to dispatch Task Sync agent ("sync now") after the braindump.

## Output

```
> [!success] ⚡ FRAGMENT STASHED
> `stash` · Saved to: 00 - INBOX/{filename}
> Domain: {domain} · Type: {type} · Energy: {energy}
>
> **Suggested warp links:** [[Note A]], [[Note B]]
> **Route when ready:** {destination}
> **Action items captured:** {N} (filed to Initiatives / held / dropped) — sync via Task Sync agent
```

If Atlas-ready: `> [!tip] 🔮 Galaxy candidate` — propose Galaxy Extractor agent dispatch.

Action items must be specific (who, what, when). Capture FIRST, classify SECOND.
