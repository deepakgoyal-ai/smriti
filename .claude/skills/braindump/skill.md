---
name: braindump
description: "Capture raw thoughts, classify, extract action items, file correctly"
version: 1.0
---

# /braindump

> Raw thought capture. Saves first, classifies second, routes third.

---

## 1. Capture

Save raw input to `00 - INBOX/YYYY-MM-DD-braindump-{slug}.md`. Preserve original in blockquote.

---

## 2. Classify

- **Domain:** siddhi | personal | smriti (match to your `02 - AREAS/` folders)
- **Type:** idea | task | question | insight | reference
- **Energy:** high | medium | low
- **Urgency:** now | soon | someday

---

## 3. Structure

- Add YAML frontmatter with classification metadata
- Extract action items as checkboxes
- Create `[[wikilinks]]` for key concepts

---

## 4. Connect

- Search vault for related notes, suggest 3-5 connections
- If Galaxy-ready, suggest `/extract`

---

## 5. Route

Propose destination folder. Ask confirmation before moving.

---

## 6. Push Action Items to Todoist (Optional)

> Skip if Todoist not configured.

- Route by domain using project/section IDs from `.claude/cache/L1-static.md`
- Priority: P3 default, P2 if urgent
- Description: `Source: [[braindump-filename]]`
- Write task ID back: `- [ ] Action item <!-- tid:TODOIST_TASK_ID -->`

---

## Output

```
> [!success] FRAGMENT STASHED
> Saved to: 00 - INBOX/{filename}
> Domain: {domain} · Type: {type} · Energy: {energy}
>
> **Suggested links:** [[Note A]], [[Note B]]
> **Route when ready:** {destination}
> **Action items → Todoist:** {N} tasks created (or "not configured")
```

If Galaxy-ready: suggest `/extract`.

---

## Rules

- Capture FIRST, classify SECOND
- Action items must be specific (who, what, when)
- Never lose input — if classification fails, save to INBOX anyway
