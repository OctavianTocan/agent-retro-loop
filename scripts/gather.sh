#!/usr/bin/env bash
# gather.sh: print session transcript paths modified within the last N hours.
#
# Usage:
#   AGENTS_DIR="$HOME/.openclaw/agents" scripts/gather.sh [hours] [agents-csv|all]
#
# This script is intentionally small. Adapt BASE and the find pattern for your agent runtime.
set -euo pipefail

HOURS="${1:-4}"
AGENTS_CSV="${2:-main}"
MINS=$((HOURS * 60))
BASE="${AGENTS_DIR:-$HOME/.openclaw/agents}"

if [[ ! -d "$BASE" ]]; then
  echo "agents directory not found: $BASE" >&2
  exit 1
fi

if [[ "$AGENTS_CSV" == "all" ]]; then
  mapfile -t DIRS < <(find "$BASE" -mindepth 1 -maxdepth 1 -type d | sort)
else
  DIRS=()
  IFS="," read -ra NAMES <<< "$AGENTS_CSV"
  for name in "${NAMES[@]}"; do
    [[ -d "$BASE/$name" ]] && DIRS+=("$BASE/$name")
  done
fi

if [[ ${#DIRS[@]} -eq 0 ]]; then
  echo "no matching agent dirs under $BASE" >&2
  exit 1
fi

find "${DIRS[@]}" -path "*/sessions/*.jsonl" \
  ! -name "*.trajectory.jsonl" \
  -mmin -"$MINS" \
  -printf "%T@\t%p\n" 2>/dev/null \
  | sort -rn \
  | cut -f2-
