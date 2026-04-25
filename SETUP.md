# SMRITI Setup Guide (for Claude Code)

> This file is read by Claude Code when the user pastes the setup prompt.
> Follow these steps in order. Ask the user for input where marked. Be conversational.

## Step 1: Detect Environment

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

## Step 5: Todoist (Optional)

Ask: "Do you use Todoist for task management? SMRITI can sync tasks bi-directionally. (y/n)"

If yes:
- Ask for project IDs (Personal, SIDDHI, SMRITI)
- Replace `{{TODOIST_PERSONAL_ID}}`, `{{TODOIST_SIDDHI_ID}}`, `{{TODOIST_SMRITI_ID}}` in L1 cache
- Note: They'll also need the Todoist MCP server (`@greirson/mcp-todoist`)

If no:
- IDs stay as `NOT_CONFIGURED` — skills will skip Todoist operations

## Step 6: Create Areas

Create `02 - AREAS/SIDDHI/CLAUDE.md`:
```markdown
# SIDDHI — Long-Term Goal Pursuit

> SIDDHI (Sanskrit: achievement, mastery). Your structured path to a long-term goal.

## What This Is

Your goal tracking area. Weekly plans, session notes, progress tracking.

## Current Status

- **Phase:** 1
- **Current week:** Week 1
- **Plan:** See `Weekly Plans/` for detailed weekly breakdowns

## Folder Structure

`Weekly Plans/Week-*.md` · `Session Notes/W{NN}/` · `Progress Log.md`

## Key Rules

- Weekly plans use your time slots from L1 cache
- Galaxy target: 2 notes/week minimum
- One session note per day
- `/siddhi-session start` and `/siddhi-session close` handle all tracking
```

The SADHANA file already exists in the repo at `02 - AREAS/SADHANA/SADHANA.md` with a full operating system template. No need to create it — just confirm to the user that they should customize it.

## Step 7: Create Today's Daily Note Directory

```bash
mkdir -p "00 - INBOX/Daily Notes/{YYYY}/{MMM}"
```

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
> **Optional:**
> - Edit `.claude/cache/L1-static.md` to customize tags and daily schedule
> - Add more areas in `02 - AREAS/`
> - Install Obsidian plugins: Dataview, Templater, Calendar
```
