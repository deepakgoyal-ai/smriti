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

# --- Step 3: Todoist Sprint Board (Optional) ---
echo ""
echo "Todoist integration is optional. It enables task syncing between"
echo "your vault Project files and a single Todoist Sprint Board project."
echo "Requires @greirson/mcp-todoist MCP server."
echo ""
echo "Before answering yes:"
echo "  1. In Todoist, create a project named 'Sprint Board'"
echo "  2. Add 5 sections in this exact order: Inbox · Percolating · Backlog · Planned · Icebox"
echo "  3. Copy the project ID + each section ID from the URLs"
echo ""
read -p "Configure Todoist Sprint Board? (y/n): " CONFIGURE_TODOIST

SPRINT_BOARD_PROJECT_ID="NOT_CONFIGURED"
SPRINT_BOARD_INBOX_ID="NOT_CONFIGURED"
SPRINT_BOARD_PERCOLATING_ID="NOT_CONFIGURED"
SPRINT_BOARD_BACKLOG_ID="NOT_CONFIGURED"
SPRINT_BOARD_PLANNED_ID="NOT_CONFIGURED"
SPRINT_BOARD_ICEBOX_ID="NOT_CONFIGURED"

if [[ "$CONFIGURE_TODOIST" == "y" || "$CONFIGURE_TODOIST" == "Y" ]]; then
  echo ""
  echo "Enter your Sprint Board IDs (find them in the Todoist URL when you open each):"
  read -p "  Sprint Board project ID: " SPRINT_BOARD_PROJECT_ID
  read -p "  Inbox section ID: " SPRINT_BOARD_INBOX_ID
  read -p "  Percolating section ID: " SPRINT_BOARD_PERCOLATING_ID
  read -p "  Backlog section ID: " SPRINT_BOARD_BACKLOG_ID
  read -p "  Planned section ID: " SPRINT_BOARD_PLANNED_ID
  read -p "  Icebox section ID: " SPRINT_BOARD_ICEBOX_ID
fi

# --- Step 4: Replace placeholders (using python3 for safety with special chars) ---
echo ""
echo "Configuring your vault..."

SYNC_RULES_PATH="02 - AREAS/SADHANA/Todoist Sync Rules.md"

if command -v python3 &> /dev/null; then
  python3 -c "
import pathlib

substitutions = {
    '{{YOUR_NAME}}': '''$USER_NAME''',
    '{{YOUR_DESCRIPTION}}': '''$USER_DESCRIPTION''',
    '{{YYYY-MM-DD}}': '$TODAY',
    '{{DAY_START}}': '$DAY_START',
    '{{DAY_END}}': '$DAY_END',
    '{{SPRINT_BOARD_PROJECT_ID}}': '$SPRINT_BOARD_PROJECT_ID',
    '{{SPRINT_BOARD_INBOX_ID}}': '$SPRINT_BOARD_INBOX_ID',
    '{{SPRINT_BOARD_PERCOLATING_ID}}': '$SPRINT_BOARD_PERCOLATING_ID',
    '{{SPRINT_BOARD_BACKLOG_ID}}': '$SPRINT_BOARD_BACKLOG_ID',
    '{{SPRINT_BOARD_PLANNED_ID}}': '$SPRINT_BOARD_PLANNED_ID',
    '{{SPRINT_BOARD_ICEBOX_ID}}': '$SPRINT_BOARD_ICEBOX_ID',
}

targets = [
    pathlib.Path('CLAUDE.md'),
    pathlib.Path('.claude/cache/L1-static.md'),
    pathlib.Path('$SYNC_RULES_PATH'),
]

for path in targets:
    if not path.exists():
        continue
    text = path.read_text()
    for placeholder, value in substitutions.items():
        text = text.replace(placeholder, value)
    path.write_text(text)
"
else
  # Fallback to sed (may break on special characters in description)
  echo "Warning: python3 not found, using sed (special characters in name/description may cause issues)"

  apply_sed() {
    local file="$1"
    [ -f "$file" ] || return 0
    if [[ "$OS" == "macOS" ]]; then
      SED_INPLACE=(-i '')
    else
      SED_INPLACE=(-i)
    fi
    sed "${SED_INPLACE[@]}" \
      -e "s|{{YOUR_NAME}}|$USER_NAME|g" \
      -e "s|{{YOUR_DESCRIPTION}}|$USER_DESCRIPTION|g" \
      -e "s|{{YYYY-MM-DD}}|$TODAY|g" \
      -e "s|{{DAY_START}}|$DAY_START|g" \
      -e "s|{{DAY_END}}|$DAY_END|g" \
      -e "s|{{SPRINT_BOARD_PROJECT_ID}}|$SPRINT_BOARD_PROJECT_ID|g" \
      -e "s|{{SPRINT_BOARD_INBOX_ID}}|$SPRINT_BOARD_INBOX_ID|g" \
      -e "s|{{SPRINT_BOARD_PERCOLATING_ID}}|$SPRINT_BOARD_PERCOLATING_ID|g" \
      -e "s|{{SPRINT_BOARD_BACKLOG_ID}}|$SPRINT_BOARD_BACKLOG_ID|g" \
      -e "s|{{SPRINT_BOARD_PLANNED_ID}}|$SPRINT_BOARD_PLANNED_ID|g" \
      -e "s|{{SPRINT_BOARD_ICEBOX_ID}}|$SPRINT_BOARD_ICEBOX_ID|g" \
      "$file"
  }

  apply_sed "CLAUDE.md"
  apply_sed ".claude/cache/L1-static.md"
  apply_sed "$SYNC_RULES_PATH"
fi

# --- Step 5: Add your own Areas (Optional, loop) ---
echo ""
echo "================================================"
echo "  Add Your Own Areas (Optional)"
echo "================================================"
echo ""
echo "Each Area gets:"
echo "  - 02 - AREAS/{Area}/{Area} Playbook.md (canonical sections)"
echo "  - 02 - AREAS/{Area}/CLAUDE.md (Claude context)"
echo "  - 01 - PROJECTS/{Area}/ (matching Projects folder)"
echo ""
echo "Skip if you want to think about Areas later — duplicate"
echo "02 - AREAS/Example-Area/ manually whenever you're ready."
echo ""

CREATED_AREAS=()

while true; do
  echo ""
  read -p "Add an area now? (y/n): " ADD_AREA
  if [[ "$ADD_AREA" != "y" && "$ADD_AREA" != "Y" ]]; then
    break
  fi

  read -p "  Area name (e.g., Work, Learning, Health): " AREA_NAME
  AREA_NAME="${AREA_NAME## }"
  AREA_NAME="${AREA_NAME%% }"

  if [[ -z "$AREA_NAME" ]]; then
    echo "  ! Empty name — skipping"
    continue
  fi

  AREA_LOWER=$(echo "$AREA_NAME" | tr '[:upper:]' '[:lower:]')
  AREA_TAG=$(echo "$AREA_LOWER" | tr ' ' '-')

  if [[ "$AREA_LOWER" == "sadhana" || "$AREA_LOWER" == "example-area" ]]; then
    echo "  ! '$AREA_NAME' is reserved — skipping"
    continue
  fi

  AREA_PATH="02 - AREAS/$AREA_NAME"
  PROJECTS_PATH="01 - PROJECTS/$AREA_NAME"

  if [[ -d "$AREA_PATH" ]]; then
    echo "  ! '$AREA_PATH' already exists — skipping"
    continue
  fi

  cp -r "02 - AREAS/Example-Area" "$AREA_PATH"
  mv "$AREA_PATH/Example-Area Playbook.md" "$AREA_PATH/$AREA_NAME Playbook.md"

  for f in "$AREA_PATH/CLAUDE.md" "$AREA_PATH/$AREA_NAME Playbook.md"; do
    if [[ "$OS" == "macOS" ]]; then
      sed -i '' \
        -e "s|Example-Area|$AREA_NAME|g" \
        -e "s|\\[example,|[$AREA_TAG,|g" \
        "$f"
    else
      sed -i \
        -e "s|Example-Area|$AREA_NAME|g" \
        -e "s|\\[example,|[$AREA_TAG,|g" \
        "$f"
    fi
  done

  mkdir -p "$PROJECTS_PATH"
  touch "$PROJECTS_PATH/.gitkeep"

  CREATED_AREAS+=("$AREA_NAME")
  echo "  ✓ Created '$AREA_PATH/' (Playbook + CLAUDE.md, 'Example-Area' → '$AREA_NAME')"
  echo "  ✓ Created '$PROJECTS_PATH/'"
  echo "  → Don't forget: add '#$AREA_TAG' to .claude/cache/L1-static.md Section 1 (Tag Taxonomy)"
done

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

# --- Step 7.5: Scripts + native statusline (v2.1) ---
echo ""
echo "Configuring automation scripts..."

# Make the shipped helper scripts executable (cadence + statusline).
if [ -d ".claude/scripts" ]; then
  chmod +x .claude/scripts/*.sh 2>/dev/null || true
  echo "  - .claude/scripts/*.sh made executable"
fi

STATUSLINE_CONFIGURED="no"
echo ""
echo "The SMRITI statusline is an optional 5-row HUD inside Claude Code:"
echo "  per-area project counts, today's Quests/Bounties, inbox, model + context bar."
echo "  (The weekly Mon-Sun row needs Todoist; without it that row shows ·/· and"
echo "   everything else still works.)"
echo ""
read -p "Enable the SMRITI statusline? (y/n): " CONFIGURE_STATUSLINE

if [[ "$CONFIGURE_STATUSLINE" == "y" || "$CONFIGURE_STATUSLINE" == "Y" ]]; then
  # Optional: personalise the L1 location label.
  read -p "  Location label for the HUD (e.g., 'LONDON, UK' — blank to skip): " HUD_CITY
  if [[ -n "$HUD_CITY" ]] && [ -f ".claude/scripts/smriti-statusline.sh" ]; then
    if [[ "$OS" == "macOS" ]]; then
      sed -i '' -e "s|🌍 YOUR CITY|🌍 $HUD_CITY|" ".claude/scripts/smriti-statusline.sh"
    else
      sed -i -e "s|🌍 YOUR CITY|🌍 $HUD_CITY|" ".claude/scripts/smriti-statusline.sh"
    fi
    echo "  - HUD location set to '$HUD_CITY'"
  fi

  # Wire the statusLine into user-global Claude Code settings (~/.claude/settings.json).
  SETTINGS_PATH="$HOME/.claude/settings.json"
  if command -v python3 &> /dev/null; then
    python3 -c "
import json, os
sp = '$SETTINGS_PATH'
vault = '''$VAULT_PATH'''
os.makedirs(os.path.dirname(sp), exist_ok=True)
settings = {}
if os.path.exists(sp):
    try:
        with open(sp) as f: settings = json.load(f)
    except Exception:
        settings = {}
settings['statusLine'] = {
    'type': 'command',
    'command': \"bash '\" + vault + \"/.claude/scripts/smriti-statusline.sh'\"
}
with open(sp, 'w') as f:
    json.dump(settings, f, indent=2)
" && { echo "  - statusLine wired into ~/.claude/settings.json"; STATUSLINE_CONFIGURED="yes"; } \
     || echo "  - Could not auto-wire statusLine — see SETUP.md Step 7.5 to add it manually."
  else
    echo "  - python3 not found; add the statusLine block manually — see SETUP.md Step 7.5."
  fi

  # Prime the cache once so the HUD renders immediately.
  if [ -f ".claude/scripts/statusline-cache.sh" ]; then
    bash .claude/scripts/statusline-cache.sh 2>/dev/null || true
    echo "  - statusline cache primed"
  fi

  if [[ "$SPRINT_BOARD_PROJECT_ID" == "NOT_CONFIGURED" ]]; then
    echo "  - Note: Todoist not configured — the weekly Mon-Sun row will show ·/· until you enable it."
  fi
fi

# --- Step 8: Summary ---
echo ""
echo "  - CLAUDE.md configured"
echo "  - L1 cache configured"
echo "  - Todoist Sync Rules configured"
echo "  - Automation scripts executable$( [[ "$STATUSLINE_CONFIGURED" == "yes" ]] && echo "; statusline enabled" || echo "" )"
echo "  - SADHANA operating system ready (customize in 02 - AREAS/SADHANA/)"
echo "  - Example-Area scaffold left in place as a reference (safe to delete once you don't need it)"
echo "  - Daily note directory ready"

if [[ ${#CREATED_AREAS[@]} -gt 0 ]]; then
  echo "  - Areas created: ${CREATED_AREAS[*]}"
  echo "    (remember to add their tags to L1 cache Section 1)"
else
  echo "  - No custom Areas added (you can run setup.sh again later)"
fi

if [[ "$SPRINT_BOARD_PROJECT_ID" != "NOT_CONFIGURED" ]]; then
  echo "  - Sprint Board IDs substituted into cache + sync rules"
else
  echo "  - Todoist skipped (placeholders remain; re-run setup.sh or hand-edit to enable later)"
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
echo "  - Re-run setup.sh anytime to add more Areas or enable Todoist later"
echo "  - Install Obsidian plugins: Dataview, Templater, Calendar"
echo "  - Set up Todoist MCP for task syncing"
echo ""
