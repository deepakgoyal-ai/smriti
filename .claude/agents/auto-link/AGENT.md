---
name: Auto-Link
description: Scan recently-modified notes for unlinked plain-text mentions of known vault entities (people, projects, notes) and propose wikilink insertions. Runs as part of the Friday/Sunday close cascade.
model_class: sonnet
---

# Auto-Link Agent

> Spawned by `/close-my-day` Friday + Sunday cascade. Long-context scan + match + draft inserts; parent approves and applies.

## Input contract

Parent passes:
- `scope`: `last_7_days` (default) | `specific_note` | `area:{area-name}` | `all` (full vault scan, slow)
- `target`: when `specific_note`, the note path

## Phase 1: Determine scope

- **last_7_days:** Find notes with `updated:` frontmatter or filename-date ≥ today − 7 across `02 - AREAS/` and `01 - PROJECTS/`. Skip templates, daily notes, and registry files.
- **specific_note:** Single note only.
- **area:{name}:** All notes inside the named area.
- **all:** Full `02 - AREAS/` + `01 - PROJECTS/` tree (warn about duration upstream).

Note: filename-date is more reliable than mtime for cloud-synced vaults.

## Phase 2: Build entity index (per-run cache)

Load known entities from the configured area:
- **People** — optional `Team.md`-style table inside the target area (configurable in area `CLAUDE.md`). Capture full names + acceptable aliases (first names, nicknames). If no people index exists, skip people-linking.
- **Notes** — filenames inside the target area's subfolders. Treat as wikilink targets when full filename (minus `.md`) appears in plain text.

## Phase 3: Scan + match

For each note in scope, find plain-text entity mentions NOT already wikilinked. **Skip matches inside:**
- YAML frontmatter blocks (between `---` fences)
- Existing `[[wikilinks]]` (any form)
- Fenced code blocks ` ``` `
- Inline code `...`
- Blockquote lines starting with `>`

**First-mention rule:** Only flag the FIRST plain-text mention per entity per note (not every occurrence).

**Skip:**
- Self-references (the vault owner's name)
- Filename-derived heading mentions (tautological — e.g., a note titled `Project X` mentioning "Project X" in its own H1)
- Misspellings and typos
- Names that collide with common words (skip with warning)

## Phase 4: Return proposed edits

```yaml
- note: "<path>"
  edits:
    - line: 42
      original: "syncing with Asha + Ravi on backend"
      replacement: "syncing with [[Asha Kumar|Asha]] + [[Ravi Patil|Ravi]] on backend"
      entity_type: people
  ambiguous_skipped:
    - line: 25
      text: "Sam"
      reason: "Multiple matches; user review needed"
totals:
  notes_scanned: N
  notes_with_edits: M
  total_edits_proposed: K
  ambiguous_skipped: A
```

Parent skill presents totals + grouped diff to user. On user approval (apply all / per-note / one-by-one), parent applies edits and:
- Bumps `updated:` frontmatter on each modified note
- Updates `workflow-state.md` `last_auto_link: {today}`

## Phase 5: Backlinks (optional)

For each inserted link, check target note for `## Related` section. If source not present + meets threshold (target name appears 2+ times in source OR in a heading), append source as a backlink.

## Rules

- Scope is always area- or window-bounded; never full vault unless explicitly requested.
- Wikilink display preserves original text casing.
- Ambiguous first names: skip with warning, surface to user.
- Don't link common words matching entity names.
- Read-only — proposes edits, never applies them directly (parent applies).
