#!/bin/bash
# statusline-cache.sh — precompute the SLOW parts of the SMRITI statusline.
# Writes .claude/cache/statusline-state so the live statusline
# (smriti-statusline.sh) does ZERO folder scanning per render.
#
# Rebuilt by: start-my-day (morning) + close-my-day (evening). Run standalone
# any time. All reads are LOCAL (no network) — safe + fast (~60ms).
#
#   AREA_<name>="T D A"   per-area total / done / active project counts
#                         (areas auto-derived from 01 - PROJECTS/<Area>/ folders)
#   WEEK_<0..6>="d t"     Mon..Sun done/total (Quests+Bounties per daily note)
#   QUESTS / BOUNTIES     today's Quests / Bounties totals
#   BUILT                 timestamp
set -uo pipefail

# self-locating: script lives at <vault>/.claude/scripts/ → ../.. is vault root
# (portable; override with SMRITI_VAULT if ever needed).
VAULT="${SMRITI_VAULT:-$(cd "$(dirname "${BASH_SOURCE[0]}")/../.." && pwd)}"
CACHE="$VAULT/.claude/cache/statusline-state"
mkdir -p "$VAULT/.claude/cache"

# ---- per-area project counts (T=has status: · D=done · A=active) ------------
# Areas are auto-derived from the sub-folders of 01 - PROJECTS/ — drop-in for
# any vault, no hardcoded area names. Var name = AREA_<folder-name-with-spaces
# collapsed to underscores>.
areas_block() {
  local dir a var T D A
  for dir in "$VAULT/01 - PROJECTS"/*/; do
    [ -d "$dir" ] || continue
    a="$(basename "$dir")"
    # sanitize to a valid shell identifier (spaces, hyphens, etc → _)
    var="AREA_$(printf '%s' "$a" | sed 's/[^A-Za-z0-9]/_/g')"
    T=$(grep -rls '^status:'        "$dir" --include='*.md' 2>/dev/null | wc -l | tr -d ' ')
    D=$(grep -rls '^status: done'   "$dir" --include='*.md' 2>/dev/null | wc -l | tr -d ' ')
    A=$(grep -rls '^status: active' "$dir" --include='*.md' 2>/dev/null | wc -l | tr -d ' ')
    printf '%s="%s %s %s"\n' "$var" "${T:-0}" "${D:-0}" "${A:-0}"
  done
}

# ---- daily-note done/total for Quests+Bounties combined ---------------------
note_path() {  # $1 = YYYY-MM-DD -> full daily-note path
  local d="$1" y mm
  y=$(date -j -f '%Y-%m-%d' "$d" '+%Y' 2>/dev/null) || return
  mm=$(date -j -f '%Y-%m-%d' "$d" '+%m-%b' 2>/dev/null) || return
  printf '%s' "$VAULT/00 - INBOX/Daily Notes/$y/$mm/$d.md"
}

# ---- current week Mon..Sun ---------------------------------------------------
# The Sprint-Board-sourced per-day done/scheduled sidecar is written by
# start-my-day / close-my-day (they hold the Todoist connection). This local
# script only READS it, and only when it is stamped for the CURRENT week.
# Missing/stale (or Todoist not configured) → emit ·/· (0 0). This is the
# graceful NOT_CONFIGURED degradation for the weekly line.
SIDECAR="$VAULT/.claude/cache/todoist-week-state"
week_block() {
  local dow monoff mon ws wd
  dow=$(date '+%u'); monoff=$((dow - 1))
  mon=$(date -j -v-"${monoff}"d '+%Y-%m-%d')   # this week's Monday
  if [ -f "$SIDECAR" ]; then
    ws=$(sed -n 's/^WEEK_WEEKSTART="\{0,1\}\([0-9-]*\).*/\1/p' "$SIDECAR" | head -1)
    if [ "$ws" = "$mon" ]; then
      grep -E '^WEEK_[0-6]=' "$SIDECAR"
      return
    fi
  fi
  for wd in 0 1 2 3 4 5 6; do printf 'WEEK_%s="0 0"\n' "$wd"; done
}

# ---- today's Quests / Bounties totals (from the daily note — no network) ----
today_qb() {
  local n dq dt bq bt
  n="$(note_path "$(date '+%Y-%m-%d')")"
  if [ -n "$n" ] && [ -f "$n" ]; then
    read -r dq dt < <(awk '
      /^## / { inb=0 } /^##[^#]*[Qq]uests/ { inb=1; next }
      inb && /^[ \t]*([-*]|[0-9]+\.)[ \t]+\[[ xX]\][ \t]*[^ \t]/ { tot++; if ($0 ~ /^[ \t]*([-*]|[0-9]+\.)[ \t]+\[[xX]\]/) done++ }
      END { printf "%d %d", done+0, tot+0 }' "$n" 2>/dev/null)
    read -r bq bt < <(awk '
      /^## / { inb=0 } /^##[^#]*[Bb]ounties/ { inb=1; next }
      inb && /^[ \t]*([-*]|[0-9]+\.)[ \t]+\[[ xX]\][ \t]*[^ \t]/ { tot++; if ($0 ~ /^[ \t]*([-*]|[0-9]+\.)[ \t]+\[[xX]\]/) done++ }
      END { printf "%d %d", done+0, tot+0 }' "$n" 2>/dev/null)
  fi
  printf 'QUESTS="%s %s"\nBOUNTIES="%s %s"\n' "${dq:-0}" "${dt:-0}" "${bq:-0}" "${bt:-0}"
}

# ---- write cache IN PLACE --------------------------------------------------
# Build into a temp, then copy the CONTENT into the existing $CACHE (cat >),
# NOT `mv`. `mv` replaces the file object → some cloud-sync clients then fork
# rival copies at the same path. In-place write keeps the inode so it syncs as
# a content edit and never forks.
TMP="$CACHE.tmp.$$"
{
  echo "# smriti statusline cache — rebuilt by statusline-cache.sh"
  printf 'BUILT="%s"\n' "$(date '+%Y-%m-%d %H:%M')"
  areas_block
  week_block
  today_qb
} > "$TMP" 2>/dev/null && cat "$TMP" > "$CACHE" && rm -f "$TMP"
