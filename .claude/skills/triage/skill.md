---
name: triage
description: Process and route items from 00 - INBOX to correct IPARAG folders
version: 1.0
---

# /triage — Inbox Processing

## Trigger
`/triage` or "process the inbox".

## Steps

1. **Scan** `00 - INBOX/` (exclude `Daily Notes/`)
2. **Classify each note:**
   - Project task → `01 - PROJECTS/`
   - Ongoing area → `02 - AREAS/{area}/`
   - Reference → `03 - RESOURCES/{category}/`
   - Completed/outdated → `04 - ARCHIVES/`
   - Atomic idea → `05 - GALAXY (The Atlas)/`
   - Unsure → leave with `#status/inbox`
3. **Per note:** add/update frontmatter, add taxonomy tags, suggest 3-5 wikilinks, rename to `YYYY-MM-DD-slug.md` if needed
4. **Show routing table**, ask confirmation before moving

Never delete notes. Never move Daily Notes. When unsure, ask. Only reference existing notes.

## Output

```
> [!abstract] DROP ZONE SCAN — {N} fragments detected
```

| Fragment | Destination | Tags | Links | Action |
|----------|-------------|------|-------|--------|
| note.md | 02 - AREAS/ | topic | [[Related]] | route |

```
> [!tip] ROUTING SUGGESTION
> {N} to route · {N} Galaxy candidates — confirm to proceed.
```

```
> [!check] DROP ZONE CLEAR
> {N} routed · {N} Galaxy candidates · {N} left in inbox
```
