---
name: triage
description: Process and route items from 00 - INBOX to correct IPARAG folders
version: 2.0
model_class: sonnet
---

# /triage — Inbox Processing

> Heavy lift (scan + classify + propose) delegated to **Inbox Triage agent** (long-context). This skill is the interactive routing harness.

## Trigger

- `/triage` — full INBOX scan
- `/triage inbox` — INBOX queue only

## Phase 1: Dispatch Inbox Triage agent

```
Agent(subagent_type="Inbox Triage", mode={full|inbox_only})
→ returns: inbox_queue: [...]
```

## Phase 2: INBOX queue — interactive routing

Show routing table from agent's `inbox_queue`:

| Fragment | Destination | Tags | Warp Links | Action |
|---|---|---|---|---|
| {file} | {IPARAG path} | {tags} | {wikilinks} | commit / edit / skip |

For each row, ask confirmation. On confirm: add/update frontmatter, add tags, suggest wikilinks, rename to `YYYY-MM-DD-slug.md`, move to destination.

## Output

```
> [!check] ✅ DROP ZONE CLEAR
> {N} committed · {N} exalted · {N} left in stash
```

## Rules

- Never delete notes. Never move Daily Notes.
- When unsure → ask.
- Only reference existing notes (agent verifies wikilink targets before proposing).
- Tags from L1 cache §1 taxonomy only.
