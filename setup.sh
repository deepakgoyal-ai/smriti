#!/bin/bash
# SMRITI Setup — Configure your AI-powered Second Brain
# Run this after cloning: ./setup.sh
#
# Platform: macOS, Linux, Windows (via WSL or Git Bash)
# Primary setup method: Claude-guided (see README)
# This script is the manual/scripted fallback.

set -e

echo ""
echo "================================================"
echo "  SMRITI — AI-Powered Second Brain Setup"
echo "================================================"
echo ""

# --- Detect OS ---
OS="unknown"
if [[ "$OSTYPE" == "darwin"* ]]; then
  OS="macOS"
elif [[ "$OSTYPE" == "linux"* ]]; then
  OS="Linux"
elif [[ "$OSTYPE" == "msys" || "$OSTYPE" == "cygwin" ]]; then
  OS="Windows (Git Bash)"
fi
echo "Detected: $OS"

VAULT_PATH="$(pwd)"
TODAY=$(date +%Y-%m-%d)

# --- Step 1: Check prerequisites ---
if ! command -v npx &> /dev/null; then
  echo ""
  echo "Warning: npx not found. You'll need Node.js for the Obsidian MCP server."
  echo "Install from: https://nodejs.org/"
fi

# --- Step 2: Basic Info ---
echo ""
read -p "Your name: " USER_NAME
read -p "Describe yourself in one line (e.g., Software Engineer pursuing AI mastery): " USER_DESCRIPTION
echo ""
read -p "What time does your day start? (e.g., 5 AM, 6 AM, 7 AM): " DAY_START
read -p "What time does your day end? (e.g., 9 PM, 10 PM, 11 PM): " DAY_END

# --- Step 3: Todoist (Optional) ---
echo ""
echo "Todoist integration is optional. It enables task syncing between"
echo "your vault and Todoist. Requires @greirson/mcp-todoist MCP server."
echo ""
read -p "Configure Todoist? (y/n): " CONFIGURE_TODOIST

TODOIST_PERSONAL_ID="NOT_CONFIGURED"
TODOIST_SIDDHI_ID="NOT_CONFIGURED"
TODOIST_SMRITI_ID="NOT_CONFIGURED"

if [[ "$CONFIGURE_TODOIST" == "y" || "$CONFIGURE_TODOIST" == "Y" ]]; then
  echo ""
  echo "Enter your Todoist project IDs (find them in Todoist app → project URL):"
  read -p "  Personal project ID: " TODOIST_PERSONAL_ID
  read -p "  SIDDHI project ID: " TODOIST_SIDDHI_ID
  read -p "  SMRITI/Vault project ID (or press Enter to skip): " TODOIST_SMRITI_ID
  TODOIST_SMRITI_ID=${TODOIST_SMRITI_ID:-NOT_CONFIGURED}
fi

# --- Step 4: Replace placeholders (using python3 for safety with special chars) ---
echo ""
echo "Configuring your vault..."

if command -v python3 &> /dev/null; then
  python3 -c "
import pathlib

# CLAUDE.md
claude_md = pathlib.Path('CLAUDE.md').read_text()
claude_md = claude_md.replace('{{YOUR_NAME}}', '''$USER_NAME''')
claude_md = claude_md.replace('{{YOUR_DESCRIPTION}}', '''$USER_DESCRIPTION''')
pathlib.Path('CLAUDE.md').write_text(claude_md)

# L1 Cache
l1 = pathlib.Path('.claude/cache/L1-static.md').read_text()
l1 = l1.replace('{{YYYY-MM-DD}}', '$TODAY')
l1 = l1.replace('{{TODOIST_PERSONAL_ID}}', '$TODOIST_PERSONAL_ID')
l1 = l1.replace('{{TODOIST_SIDDHI_ID}}', '$TODOIST_SIDDHI_ID')
l1 = l1.replace('{{TODOIST_SMRITI_ID}}', '$TODOIST_SMRITI_ID')
l1 = l1.replace('{{DAY_START}}', '$DAY_START')
l1 = l1.replace('{{DAY_END}}', '$DAY_END')
pathlib.Path('.claude/cache/L1-static.md').write_text(l1)
"
else
  # Fallback to sed (may break on special characters in description)
  echo "Warning: python3 not found, using sed (special characters in name/description may cause issues)"
  if [[ "$OS" == "macOS" ]]; then
    sed -i '' "s|{{YOUR_NAME}}|$USER_NAME|g" CLAUDE.md
    sed -i '' "s|{{YOUR_DESCRIPTION}}|$USER_DESCRIPTION|g" CLAUDE.md
    sed -i '' "s|{{YYYY-MM-DD}}|$TODAY|g" .claude/cache/L1-static.md
    sed -i '' "s|{{TODOIST_PERSONAL_ID}}|$TODOIST_PERSONAL_ID|g" .claude/cache/L1-static.md
    sed -i '' "s|{{TODOIST_SIDDHI_ID}}|$TODOIST_SIDDHI_ID|g" .claude/cache/L1-static.md
    sed -i '' "s|{{TODOIST_SMRITI_ID}}|$TODOIST_SMRITI_ID|g" .claude/cache/L1-static.md
    sed -i '' "s|{{DAY_START}}|$DAY_START|g" .claude/cache/L1-static.md
    sed -i '' "s|{{DAY_END}}|$DAY_END|g" .claude/cache/L1-static.md
  else
    sed -i "s|{{YOUR_NAME}}|$USER_NAME|g" CLAUDE.md
    sed -i "s|{{YOUR_DESCRIPTION}}|$USER_DESCRIPTION|g" CLAUDE.md
    sed -i "s|{{YYYY-MM-DD}}|$TODAY|g" .claude/cache/L1-static.md
    sed -i "s|{{TODOIST_PERSONAL_ID}}|$TODOIST_PERSONAL_ID|g" .claude/cache/L1-static.md
    sed -i "s|{{TODOIST_SIDDHI_ID}}|$TODOIST_SIDDHI_ID|g" .claude/cache/L1-static.md
    sed -i "s|{{TODOIST_SMRITI_ID}}|$TODOIST_SMRITI_ID|g" .claude/cache/L1-static.md
    sed -i "s|{{DAY_START}}|$DAY_START|g" .claude/cache/L1-static.md
    sed -i "s|{{DAY_END}}|$DAY_END|g" .claude/cache/L1-static.md
  fi
fi

# --- Step 5: Create SIDDHI area CLAUDE.md ---
cat > "02 - AREAS/SIDDHI/CLAUDE.md" << 'SIDDHIEOF'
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
SIDDHIEOF

# --- Step 6: Create daily note directory for today ---
YEAR=$(date +%Y)
MONTH=$(date +%b)
mkdir -p "00 - INBOX/Daily Notes/$YEAR/$MONTH"

# --- Step 7: Configure Obsidian MCP server ---
echo ""
echo "Configuring Obsidian MCP server for Claude Code..."

CLAUDE_CONFIG="$HOME/.claude.json"

if [ -f "$CLAUDE_CONFIG" ]; then
  if grep -q '"obsidian"' "$CLAUDE_CONFIG" 2>/dev/null; then
    echo "  - Obsidian MCP already configured in ~/.claude.json (skipping)"
  elif command -v python3 &> /dev/null; then
    python3 -c "
import json
config_path = '$CLAUDE_CONFIG'
vault_path = '$VAULT_PATH'
with open(config_path, 'r') as f:
    config = json.load(f)
if 'mcpServers' not in config:
    config['mcpServers'] = {}
config['mcpServers']['obsidian'] = {
    'type': 'stdio',
    'command': 'npx',
    'args': ['@bitbonsai/mcpvault@0.11.0', vault_path],
    'env': {}
}
with open(config_path, 'w') as f:
    json.dump(config, f, indent=2)
" && echo "  - Obsidian MCP configured successfully" || echo "  - Could not auto-configure. See Manual Setup in README."
  else
    echo "  - python3 not found. Configure MCP manually — see Manual Setup in README."
  fi
else
  echo "  - ~/.claude.json not found. Install Claude Code first, then re-run setup.sh"
  echo "  - Or configure manually — see Manual Setup in README."
fi

# --- Step 8: Summary ---
echo ""
echo "  - CLAUDE.md configured"
echo "  - L1 cache configured"
echo "  - SIDDHI area created"
echo "  - SADHANA operating system ready (customize in 02 - AREAS/SADHANA/)"
echo "  - Daily note directory ready"

if [[ "$TODOIST_PERSONAL_ID" != "NOT_CONFIGURED" ]]; then
  echo "  - Todoist IDs configured"
else
  echo "  - Todoist skipped (configure later in .claude/cache/L1-static.md)"
fi

echo ""
echo "================================================"
echo "  Setup complete!"
echo "================================================"
echo ""
echo "Next steps:"
echo "  1. Open this folder as an Obsidian vault"
echo "  2. Run 'claude' in this directory"
echo "  3. Type '/start-my-day' to begin"
echo ""
echo "Optional:"
echo "  - Edit .claude/cache/L1-static.md to customize tags and schedule"
echo "  - Add more areas in 02 - AREAS/"
echo "  - Install Obsidian plugins: Dataview, Templater, Calendar"
echo "  - Set up Todoist MCP for task syncing"
echo ""
