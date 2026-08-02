#!/bin/bash
# smriti-statusline.sh — SMRITI-native 5-row PAI-style Claude Code HUD.
#
# Claude Code pipes session JSON on STDIN; this prints the multi-line bar.
# SLOW parts (area scans, weekly rollup) are precomputed into
# .claude/cache/statusline-state by statusline-cache.sh (start/close my-day).
#
#   L1  🪔 SMRITI   · place · date · 🕔 time
#   L2  ⚔️ PROJECTS · <auto-derived areas> Σtotal ✅done 🔥active
#   L3  📥 INBOX n  · ⚔️ quests 🎯 bounties · 📅 Mo-Su done/total
#   L4  🛞 SARATHI  · model · SK n · AG n · context bar %
#   L5  spinner + rotating UPPERCASE status (bright, animated)
#
# Wire in ~/.claude/settings.json:  "statusLine": { "type": "command",
#   "command": "bash '<vault>/.claude/scripts/smriti-statusline.sh'" }
set -uo pipefail

# ---- CONFIG (customize) ----------------------------------------------------
# Shown on L1. Override per-machine with the SMRITI_HUD_PLACE env var.
HUD_PLACE="${SMRITI_HUD_PLACE:-🌍 YOUR CITY}"

# ---- muted palette ("Architect's Codex" — soft, desaturated) ---------------
FAINT='\033[38;5;237m'   # separator rules — barely there
DIM='\033[38;5;239m'     # dots, empty, N/A
GREY='\033[38;5;245m'    # labels
BLUE='\033[38;5;110m'    # soft steel blue
CYAN='\033[38;5;73m'     # muted teal
GREEN='\033[38;5;108m'   # sage
AMBER='\033[38;5;179m'   # muted gold
RED='\033[38;5;167m'     # muted rose
VIOLET='\033[38;5;103m'  # muted lavender
ACTIVE='\033[38;5;111m'  # status line — soft active-blue (running indicator)
BOLD='\033[1m'; UL='\033[4m'; R='\033[0m'
SEP="${FAINT}│${R}"

# ---- read session JSON from stdin ------------------------------------------
IN="$(cat 2>/dev/null || true)"
jqf() { printf '%s' "$IN" | jq -r "$1" 2>/dev/null; }
MODEL="$(jqf '.model.display_name // .model.id // "Claude"')"
CTX="$(jqf '.context_window.used_percentage // empty')"
VAULT="$(jqf '.workspace.current_dir // .workspace.project_dir // .cwd // empty')"
# fallback: derive vault from THIS script's location (portable across machines —
# script lives at <vault>/.claude/scripts/, so ../.. is the vault root).
{ [ -z "$VAULT" ] || [ ! -d "$VAULT" ]; } && VAULT="$(cd "$(dirname "${BASH_SOURCE[0]}")/../.." && pwd)"

# ---- load precomputed cache (safe: our own file) ---------------------------
CACHE="$VAULT/.claude/cache/statusline-state"
# shellcheck disable=SC1090
[ -f "$CACHE" ] && . "$CACHE" 2>/dev/null || true

# ---- L1: identity · place · date · time ------------------------------------
DATE_S="$(date '+%a %b %-d')"; TIME_S="$(date '+%H:%M')"
L1="$(printf '%b  %b   %b %b   %b   🕔 %b' \
  "${BOLD}${VIOLET}🪔 SMRITI${R}" "$SEP" \
  "${BLUE}${HUD_PLACE}${R}" "$SEP" \
  "${GREY}${DATE_S}${R}" "${GREY}${TIME_S}${R}")"

# ---- L2: PROJECTS — per-area Σtotal ✅done 🔥active (areas auto-derived) -----
# The cache emits one AREA_<name>="T D A" per 01 - PROJECTS/<Area>/ folder.
# Render each in cache order; display label = folder name (underscores→spaces),
# uppercased.
area_seg() {  # $1 DISPLAY  $2 varname
  local raw t d a; raw="${!2:-}"; read -r t d a <<<"$raw"
  printf '%b  %bΣ %s%b  %b✓ %s%b  %b▶ %s%b' \
    "${BOLD}${GREY}$1${R}" \
    "$DIM" "${t:-–}" "$R" "$GREEN" "${d:-0}" "$R" "$AMBER" "${a:-0}" "$R"
}
L2="⚔️ $(printf '%b' "${BOLD}${BLUE}PROJECTS${R}")"
if [ -f "$CACHE" ]; then
  first=1
  while IFS= read -r var; do
    [ -n "$var" ] || continue
    disp="$(printf '%s' "${var#AREA_}" | tr '_' ' ' | tr '[:lower:]' '[:upper:]')"
    if [ "$first" -eq 1 ]; then first=0; else L2="$L2  $(printf '%b' "$SEP")"; fi
    L2="$L2  $(area_seg "$disp" "$var")"
  done < <(grep -oE '^AREA_[A-Za-z0-9_]+' "$CACHE")
fi

# ---- L3: INBOX count · quests · bounties · weekly Mo-Su ---------------------
INBOX_N="$(find "$VAULT/00 - INBOX" -name '*.md' -not -path '*Daily Notes*' 2>/dev/null | wc -l | tr -d ' ')"
badge() {  # $1 icon  $2 "done total" -> icon + total, green if all done
  local d t; read -r d t <<<"${2:-0 0}"; d=${d:-0}; t=${t:-0}
  local c="$BLUE"; [ "$t" -gt 0 ] && [ "$d" -ge "$t" ] && c="$GREEN"
  [ "$t" -eq 0 ] && c="$DIM"
  printf '%b %b%s%b' "$1" "$c" "$t" "$R"
}
TODY=$(( $(date '+%u') - 1 ))         # today's weekday index 0=Mon
DAYS=(Mo Tu We Th Fr Sa Su)
week=""
for wd in 0 1 2 3 4 5 6; do
  wv="WEEK_$wd"; raw="${!wv:-0 0}"; read -r d t <<<"$raw"; d=${d:-0}; t=${t:-0}
  lab="${DAYS[$wd]}"
  if [ "$t" -eq 0 ]; then val="${DIM}·/·${R}"
  else
    if   [ "$d" -ge "$t" ]; then c="$GREEN"
    elif [ "$d" -eq 0 ];    then c="$RED"
    else                         c="$AMBER"; fi
    val="${c}${d}/${t}${R}"
  fi
  if [ "$wd" -eq "$TODY" ]; then cell="${BOLD}${CYAN}▸${lab}${R} ${val}"
  else                           cell="${GREY}${lab}${R} ${val}"; fi
  week="$week   $(printf '%b' "$cell")"
done
L3="$(printf '%b %b  %b   %b %b   %b   📅%b' \
  "📥 ${BOLD}${BLUE}INBOX${R}" "${AMBER}${INBOX_N}${R}" "$SEP" \
  "$(badge ⚔️ "${QUESTS:-0 0}")" \
  "$(badge 🎯 "${BOUNTIES:-0 0}")" \
  "$SEP" "$week")"

# ---- L4: SARATHI — model · skills · agents · context bar (live) -------------
SK="$(ls -d "$VAULT"/.claude/skills/*/ 2>/dev/null | grep -vc '/_')"
AG="$(ls -d "$VAULT"/.claude/agents/*/ 2>/dev/null | wc -l | tr -d ' ')"
N=14; pct=${CTX%.*}; pct=${pct:-0}
[ "$pct" -lt 50 ] && BAND="$GREEN" || { [ "$pct" -lt 80 ] && BAND="$AMBER" || BAND="$RED"; }
now=$(( pct * N / 100 )); mid=$(( N * 50 / 100 )); hi=$(( N * 80 / 100 ))
bar=""
for ((i=0; i<N; i++)); do
  if   [ "$i" -eq "$now" ]; then bar+="${BAND}●${R}"
  elif [ "$i" -eq "$mid" ]; then bar+="${AMBER}●${R}"
  elif [ "$i" -eq "$hi" ];  then bar+="${RED}●${R}"
  else                           bar+="${DIM}·${R}"; fi
done
[ -n "$CTX" ] && PCT_S="${BOLD}${BAND}${pct}%${R}" || PCT_S="${GREY}—${R}"
L4="$(printf '%b %b  %b  %bSK%b %b · %bAG%b %b  %b  %b %b' \
  "🛞 ${BOLD}${VIOLET}SARATHI${R}" "${CYAN}${MODEL}${R}" "$SEP" \
  "$GREY" "$R" "${BOLD}${BLUE}${SK}${R}" "$GREY" "$R" "${BOLD}${BLUE}${AG}${R}" \
  "$SEP" "$bar" "$PCT_S")"

# ---- L5: spinner + rotating UPPERCASE status (bright, animated) -------------
messages=(
  "Channeling the Oracle" "Scanning the Atlas" "Decrypting codex entries"
  "Probing warp links" "Loading skill tree" "Querying threat radar"
  "Parsing command feeds" "Exalting fragments" "Running build sequence"
  "Deploying to the codex" "Calculating XP earned" "Mapping eternal nodes"
  "Forging quest contracts" "Activating waypoints" "Syncing drop zone"
  "Indexing the SMRITI" "Ascending the codex" "Resolving warp links"
  "Committing to the vault" "Invoking SARATHI" "Unlocking skill nodes"
  "Executing build ritual" "Grinding ascendancy" "Patching active threats"
  "Pulling eternal nodes" "Stashing fragments" "Compiling quest data"
  "Merging campaign logs" "Aligning the codex" "Booting oracle core"
)
spin=(⠋ ⠙ ⠹ ⠸ ⠼ ⠴ ⠦ ⠧ ⠇ ⠏)
dots=("" "." ".." "...")
sec=$(( 10#$(date +%S) ))
idx=$(( sec % ${#messages[@]} ))
si=$(( sec % ${#spin[@]} ))
di=$(( sec % ${#dots[@]} ))
msg="$(printf '%s' "${messages[$idx]}" | tr '[:lower:]' '[:upper:]')"
L5="$(printf '%b %b' "${BOLD}${ACTIVE}${spin[$si]}${R}" "${BOLD}${ACTIVE}${msg}${dots[$di]}${R}")"

# ---- render ----------------------------------------------------------------
# status line at TOP; trailing rule divides the HUD from CC's auto-mode line
RULE="${FAINT}$(printf '─%.0s' {1..96})${R}"
printf '%b\n\n%b\n\n%b\n\n%b\n\n%b\n\n%b\n\n%b\n\n%b\n\n%b\n\n%b\n' \
  "$L5" "$RULE" "$L1" "$RULE" "$L2" "$RULE" "$L3" "$RULE" "$L4" "$RULE"
