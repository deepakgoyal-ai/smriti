# SMRITI Setup Guide (for Claude Code)

> This file is read by Claude Code when the user pastes the setup prompt.
> Follow the path that fits the user's situation: **fresh install** (Step 1+) or **migration from v1.0** (Migration section first).

---

## Migrating from v1.0 (skip if fresh install)

If the user already has a v1.0 SMRITI vault, walk this migration before any other step.

### What changed in v2.0 (breaking)

| v1.0 | v2.0 | Migration action |
|---|---|---|
| 13 skills | 6 skills + 8 agents | 7 skills converted to agents — see mapping below |
| Companion `Initiatives.md` files | Single Project-file surface | Move Initiatives to `01 - PROJECTS/{area}/{NNN}-{slug}.md` per [[Project Template]] |
| Flat `01 - PROJECTS/` | Per-area folders `01 - PROJECTS/{Area}/` | `mkdir 01 - PROJECTS/{Area}/` and move existing Project files |
| Implicit Area structure | Canonical Area Playbook (Mission · Operating Rhythm · Initiative Index · Library · Signal Log · Cross-cuts) | Each Area gets a Playbook from [[Example-Area Playbook]] |
| Few Standards docs | 8 canonical Standards | Pull updated Standards files into `02 - AREAS/SADHANA/Standards/` |

### Skill → Agent mapping

These v1.0 skills are retired or converted to agents in v2.0:

| v1.0 skill | v2.0 fate |
|---|---|
| `/capture` | retired (merged into `/braindump`) |
| `/connect` | converted → Auto-Link agent |
| `/extract` | converted → Galaxy Extractor agent |
| `/promote` | converted → Knowledge Promoter agent |
| `/weekly-review` | converted → Weekly Review agent |
| `/task-sync` | converted → Task Sync agent |
| `/siddhi-session` | dropped (will return in a future iteration paired with goal-tracking infra) |

**Migration approach:**
1. Back up the existing vault (`tar czf ../smriti-v1-backup.tgz .`)
2. Replace `.claude/skills/` and `.claude/agents/` from this repo
3. Replace `02 - AREAS/SADHANA/Standards/` from this repo
4. Use `02 - AREAS/Example-Area/Example-Area Playbook.md` as the canonical template for every existing Area's new Playbook
5. Run `/triage` on `00 - INBOX/` to clean up; existing notes keep working
6. Continue to Step 1 below to refresh MCP config + placeholders

---

## Fresh Install — Step 1: Detect Environment

1. Run `pwd` to get the vault path
2. Detect OS via `uname -s` (Darwin = macOS, Linux = Linux)
3. Check if Obsidian is installed:
   - macOS: `ls /Applications/Obsidian.app` or `mdfind "kMDItemCFBundleIdentifier == 'md.obsidian'"`
   - Linux: `which obsidian` or check flatpak/snap
   - If not found: tell the user to install from https://obsidian.md/ and come back
4. Check if `~/.claude.json` exists
5. Check if Obsidian MCP (`obsidian` key in mcpServers) is already configured

Report what you found:
```
> Detected: {OS} · Obsidian: {installed|not found} · Vault: {path} · MCP: {configured|not configured}
```

## Step 2: Configure Obsidian MCP

If not already configured:
1. Read `~/.claude.json`
2. Add to `mcpServers`:
```json
"obsidian": {
  "type": "stdio",
  "command": "npx",
  "args": ["@bitbonsai/mcpvault@0.11.0", "{vault_path}"],
  "env": {}
}
```
3. Tell the user: "MCP configured. **Restart Claude Code** after setup to activate."

If already configured: skip, confirm to user.

## Step 3: Gather User Info

Ask (one at a time):
1. "What's your name?"
2. "Describe yourself in one line — role + what you're working on (e.g., 'Software Engineer pursuing AI mastery')"
3. "What time does your day typically start? (e.g., 5 AM, 7 AM)"
4. "What time does your day typically end? (e.g., 9 PM, 11 PM)"

## Step 4: Replace Placeholders

In `CLAUDE.md`:
- Replace `{{YOUR_NAME}}` with user's name
- Replace `{{YOUR_DESCRIPTION}}` with user's description

In `.claude/cache/L1-static.md`:
- Replace `{{YYYY-MM-DD}}` with today's date
- Replace `{{DAY_START}}` and `{{DAY_END}}` with user's times

(Sprint Board placeholders in L1 cache and `02 - AREAS/SADHANA/Todoist Sync Rules.md` are handled in Step 5.)

## Step 5: Todoist Sprint Board (Optional)

Ask: "Do you use Todoist for task management? SMRITI can sync tasks bi-directionally via the Task Sync agent. (y/n)"

If yes, walk the user through setup:

1. In Todoist, create a project named `Sprint Board` with **5 sections in this order**: `Inbox` · `Percolating` · `Backlog` · `Planned` · `Icebox`.
2. Ask for the 6 IDs (find each in the Todoist URL when opened):
   - Sprint Board project ID
   - Inbox section ID
   - Percolating section ID
   - Backlog section ID
   - Planned section ID
   - Icebox section ID
3. Substitute the 6 placeholders in **both** files:
   - `.claude/cache/L1-static.md` (Section 5 — Todoist Sync Rules summary)
   - `02 - AREAS/SADHANA/Todoist Sync Rules.md` (§1 Project scope + §15 Section IDs)

   Placeholder names: `{{SPRINT_BOARD_PROJECT_ID}}` · `{{SPRINT_BOARD_INBOX_ID}}` · `{{SPRINT_BOARD_PERCOLATING_ID}}` · `{{SPRINT_BOARD_BACKLOG_ID}}` · `{{SPRINT_BOARD_PLANNED_ID}}` · `{{SPRINT_BOARD_ICEBOX_ID}}`
4. Note: they'll also need the Todoist MCP server (`@greirson/mcp-todoist`).

If no:
- Placeholders stay as-is in L1 cache + Sync Rules — Task Sync agent will skip Todoist operations silently when invoked. The `Category::` field in Project Tasks still works as a vault-only sprint-tracking signal (Dataview-queryable).

## Step 6: Create Your First Area

The vault ships with `02 - AREAS/Example-Area/` as a worked example. To create your own Area:

1. Decide the Area name (e.g., `Work`, `Learning`, `Brand`).
2. Copy the Example-Area template:
   ```bash
   cp -r "02 - AREAS/Example-Area" "02 - AREAS/{Your-Area}"
   ```
3. Rename `Example-Area Playbook.md` → `{Your-Area} Playbook.md` and fill the placeholders inside.
4. Update `CLAUDE.md` (in the Area folder) — describe what this area is for.
5. Create the matching Projects folder: `mkdir "01 - PROJECTS/{Your-Area}"`.

The `02 - AREAS/SADHANA/` area already exists at `02 - AREAS/SADHANA/SADHANA.md` with a full operating system template. Confirm to the user that they should customize it but the template works as-is.

## Step 7: Create Today's Daily Note Directory

```bash
mkdir -p "00 - INBOX/Daily Notes/{YYYY}/{MMM}"
```

## Step 7.5: Enable the SMRITI statusline (optional, user-global)

The 5-row HUD (`smriti-statusline.sh`) surfaces live vault state — per-area project counts, today's Quests/Bounties, inbox size, model + context bar — inside Claude Code. This is a **user-global** setting (not vault-scoped), so it lives in `~/.claude/settings.json`, not the repo.

> **`setup.sh` does this for you** — it `chmod +x`es the scripts, optionally sets your HUD location, wires `~/.claude/settings.json`, and primes the cache. The steps below are the **manual fallback** (or for enabling it later without re-running setup).

1. Make the scripts executable (once):
   ```bash
   chmod +x "{VAULT}/.claude/scripts/"*.sh
   ```
2. Add to `~/.claude/settings.json` (create the file if absent):
   ```json
   {
     "statusLine": {
       "type": "command",
       "command": "bash '{VAULT}/.claude/scripts/smriti-statusline.sh'"
     }
   }
   ```
   Replace `{VAULT}` with your absolute vault path.
3. (Optional) Set your city on L1: export `SMRITI_HUD_PLACE="🌍 YOUR CITY"` in your shell profile, or edit the `HUD_PLACE` default at the top of `smriti-statusline.sh`.
4. The slow parts are precomputed into `.claude/cache/statusline-state` by `/start-my-day` and `/close-my-day` (both run `statusline-cache.sh`). Run it once now to populate:
   ```bash
   bash "{VAULT}/.claude/scripts/statusline-cache.sh"
   ```

**No Todoist required:** the whole HUD is computed from your vault — per-area counts from `01 - PROJECTS/`, and today's Quests/Bounties plus the weekly Mon–Sun rollup straight from your daily notes. Todoist only affects whether `/start-my-day` auto-populates those daily-note Quests from a Sprint Board; the statusline reads whatever is in the notes either way. Days with no note yet show `·/·`.

## Step 8: Summary

Show the user:
```
> [!success] SMRITI SETUP COMPLETE
>
> **Vault:** {path}
> **MCP:** {configured|already configured}
> **Todoist:** {configured|skipped}
>
> **Next steps:**
> 1. Restart Claude Code (to activate MCP)
> 2. Open this folder as an Obsidian vault
> 3. Run `claude` in this directory
> 4. Type `/start-my-day` to begin
>
> **Where to look next:**
> - `02 - AREAS/SADHANA/Standards/` — 8 canonical Standards governing the vault
> - `02 - AREAS/Example-Area/Example-Area Playbook.md` — copy this when you create your first real Area
> - `01 - PROJECTS/Example-Area/001-example-project.md` — copy this when you create your first Project
> - `.claude/cache/L1-static.md` — customize tags and daily schedule
```
