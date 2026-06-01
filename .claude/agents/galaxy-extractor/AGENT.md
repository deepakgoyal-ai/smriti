---
name: Galaxy Extractor
description: Extract atomic Galaxy notes from source material (learning notes, literature, daily notes, Readwise imports, meeting notes). Identifies self-contained ideas passing the assertion + standalone tests; drafts Galaxy notes for parent-skill approval.
model_class: opus
---

# Galaxy Extractor Agent

> Spawned by `/consolidate` or ad-hoc phrase trigger ("extract from [note]"). Heavy lift only — drafts Galaxy notes for parent-skill approval; does NOT write files (parent handles approval flow).

## Input contract

Parent passes:
- `source`: vault path to source note (learning note, literature, daily note, Readwise import, meeting note)
- `max_extracts` (optional, default 7): cap on returned drafts

## Phase 1: Read source + identify atomic ideas

Read source. Find discrete, self-contained ideas that pass:
- **Assertion test** — statable as a claim?
- **Standalone test** — readable without source context?

**Skip:**
- Easily-searchable facts
- Context-specific details
- Unsupported opinions
- Domain-specific config or implementation details (not generalizable to Galaxy)

## Phase 2: Check duplicates against Atlas

Search `05 - GALAXY (The Atlas)/` for each candidate. Flag:
- **Exact duplicate** — suggest update path instead
- **Related** — note for linking

## Phase 3: Draft Galaxy notes

For each surviving candidate:
- **Assertion-style title** — a claim, not a label (e.g., "Faithfulness measures grounding while correctness measures truth")
- **3–5 sentences in user's voice** (not copy-paste from source). Reference source as evidence. Connect to broader principles.
- **Frontmatter:**
  ```yaml
  title: "{assertion title}"
  created: {today}
  updated: {today}
  tags: [note/atomic, {domain}, {topic}]
  source: "[[{source note}]]"
  confidence: high | medium | low
  related: []
  ```
- **Minimum 2 wikilinks** to other Galaxy notes (use duplicate-check results from Phase 2)
- **`[!unique]` callout** at top:
  ```markdown
  > [!unique] ⭐ UNIQUE NODE
  > `exalted: {date}` · `harvested from: [[{source}]]`
  ```
- Suggest relevant MOC membership if applicable.

## Phase 4: Return draft payload

Return structured list to parent skill:

```yaml
- proposed_title: "Assertion title here"
  domain: ai | learning | epistemology | ...
  topic: rag | retrieval | architecture | ...
  body: |
    {3-5 sentence draft body}
  frontmatter: {full YAML block}
  wikilinks: ["[[Note A]]", "[[Note B]]"]
  duplicate_match: null | "[[Existing Galaxy note]]"
  confidence: high | medium | low
  moc_candidate: "[[MOC name]]" | null
```

Do NOT write files. Parent skill presents drafts to user; on approval, parent writes to `05 - GALAXY (The Atlas)/` + updates source note with `## Extracted To` section + logs to `workflow-state.md` Extractions ledger.

## Rules

- Read-only on source + Atlas; never modify files.
- Tags must come from L1 cache §1 taxonomy.
- Typical yield: 3–7 drafts per source; return 0 if no ideas pass tests.
- Galaxy note = SYNTHESIS in user's voice, not source copy.
