---
name: connect
description: Find and suggest wikilinks between vault notes
version: 1.0
---

# /connect — Knowledge Graph Builder

## Context Loading
Read `.claude/cache/L1-static.md` for tag taxonomy.

## Modes

### Mode 1: Single Note (`/connect <note>`)
Read note. Search vault for semantically related notes. Suggest 5-10 `[[wikilinks]]` with one-line reasoning each. Suggest MOC membership and Galaxy links.

### Mode 2: Orphan Scan (`/connect --orphans`)
Find notes with zero outgoing links.

**Scope limits:**
- Default: scan only `02 - AREAS/` and `05 - GALAXY (The Atlas)/`
- Accept `--area <name>` to narrow further
- Max 50 orphans per run — show first 50, report total count
- Skip: daily notes, templates, state files, `.claude/`

Suggest 3 connections per orphan as actionable list.

### Mode 3: Cluster Analysis (`/connect --clusters`)
Identify note clusters that reference each other. Find gaps between clusters. Suggest bridge notes or links.

**Scope limits:**
- Default: `05 - GALAXY (The Atlas)/` only
- Accept `--include-areas` to also scan `02 - AREAS/`
- Max 100 notes analyzed per run

Only suggest links to notes that ACTUALLY EXIST. Prefer Galaxy notes over Inbox fragments. Never auto-add — present for approval.

## Output

Single note:
```
> [!info] LINKS SUGGESTED — {note name}
> {N} connections found · Review and confirm

| Target | Reason | Confidence |
|--------|--------|------------|
| [[Note A]] | Shares concept X | High |
```

Orphan scan:
```
> [!warning] ORPHAN NOTES DETECTED
> {N} notes with zero links (showing {min(N,50)})

| Orphan | Suggested Link | Reason |
|--------|----------------|--------|
```

## Rules
- Respect scope limits — never scan full vault in orphan/cluster mode
- Verify target notes exist before suggesting links
- Prefer Galaxy notes over fragments
