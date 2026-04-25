---
name: extract
description: Extract atomic Galaxy notes from learning sessions, books, or articles
version: 1.0
---

# /extract — Knowledge Extraction to Galaxy

## Trigger
`/extract <note-path>` — source can be learning note, literature note, daily note, or any knowledge-rich note.

## Steps

### 1. Read & Identify Atomic Ideas
Read source. Find discrete, self-contained ideas that pass:
- **Assertion test** — statable as a claim?
- **Standalone test** — readable without source context?
Skip easily-searchable facts, context-specific details, unsupported opinions.

### 2. Check Duplicates
Search `05 - GALAXY (The Atlas)/` for each candidate. If duplicate exists, suggest updating it. If related exists, plan to link.

### 3. Draft Galaxy Notes
Per idea:
- Assertion-style title, 3-5 sentences in user's voice (not copy-paste)
- Frontmatter: `title`, `created`, `updated`, `tags: [note/atomic, {domain}, {topic}]`, `source: "[[Source]]"`, `confidence: high|medium|low`, `related: []`
- Minimum 2 wikilinks to other Galaxy notes
- Assign to relevant MOC if exists

### 4. Present for Approval
Show numbered list with full previews and link reasoning. User approves/modifies/rejects each.

### 5. Create Notes
On approval: create in `05 - GALAXY (The Atlas)/`, update source with `## Extracted To` section.

### 6. Update State
Update `.claude/states/workflow-state.md`: log each extraction under `Extractions` with format `- YYYY-MM-DD: [[source note]] → [[Galaxy note]]`

Typical yield: 3-7 notes per source. If <2 extractable ideas, say so. Tags from taxonomy only.
