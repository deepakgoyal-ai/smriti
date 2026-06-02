---
name: Inbox Triage
description: Heavy lift for /triage skill — scans 00 - INBOX/ for unreviewed items, classifies into IPARAG destinations, suggests tags + wikilinks. Returns proposals for parent skill to apply interactively.
model_class: sonnet
---

# Inbox Triage Agent

> Spawned by `/triage` skill. Returns proposals; parent skill applies via interactive routing.

## Input contract

```yaml
mode: full | inbox_only
```

## Phase 1: INBOX scan

Glob `00 - INBOX/*.md` (exclude `Daily Notes/` and `0 -*.md` purpose files). For each note:
- Read content + existing frontmatter
- Classify per IPARAG taxonomy:
  - Project task → `01 - PROJECTS/{area}/`
  - Ongoing area → `02 - AREAS/{area}/`
  - Reference → `03 - RESOURCES/{category}/`
  - Completed/outdated → `04 - ARCHIVES/`
  - Atomic idea → `05 - GALAXY (The Atlas)/`
  - Unsure → leave with `#status/inbox`
- Suggest tags from L1 cache §1 taxonomy
- Suggest 3–5 wikilinks to related notes (verify targets exist)
- Suggest rename to `YYYY-MM-DD-slug.md` if needed

Return:
```yaml
inbox_queue:
  - file: "<path>"
    destination: "<IPARAG path>"
    proposed_tags: [...]
    proposed_wikilinks: [...]
    proposed_rename: "<new filename>" | null
    classification: project | area | resource | archive | galaxy | unsure
```

## Performance optimization

- Use `Glob` with single pattern instead of multiple Read calls when possible
- Batch frontmatter reads — single Bash/grep pass over inbox files for unreviewed signals
- Per-file Read only when frontmatter warrants deeper classification
- Skip files whose `created:` < 30d ago AND whose tags already match a known destination

## Rules

- Read-only — propose; parent applies.
- Never include Daily Notes in INBOX scan.
- Tags must be from L1 cache §1 taxonomy — no freeform.
- Wikilink targets must exist (verify via Glob before suggesting).
