#!/usr/bin/env bash
# Query ASVS controls for a specific chapter at a given level.
# Usage: query-controls.sh <chapter_id> [max_level]
#   chapter_id : e.g. V1, V8, V11
#   max_level  : 1, 2 (default), or 3 — returns controls at this level and below
# Reads /tmp/asvs-latest.json (run fetch-asvs.sh first).
set -euo pipefail

CHAPTER_ID="${1:-}"
MAX_LEVEL="${2:-2}"

if [ -z "$CHAPTER_ID" ]; then
  echo "Usage: query-controls.sh <chapter_id> [max_level]" >&2
  exit 1
fi

if [ ! -f /tmp/asvs-latest.json ]; then
  echo "❌ /tmp/asvs-latest.json not found. Run fetch-asvs.sh first." >&2
  exit 1
fi

echo "=== Controls for ${CHAPTER_ID} (Level 1–${MAX_LEVEL}) ==="

# Build level filter dynamically based on max_level
LEVEL_FILTER='.L == "1"'
if [ "$MAX_LEVEL" -ge 2 ]; then LEVEL_FILTER="${LEVEL_FILTER} or .L == \"2\""; fi
if [ "$MAX_LEVEL" -ge 3 ]; then LEVEL_FILTER="${LEVEL_FILTER} or .L == \"3\""; fi

jq -r --arg cid "$CHAPTER_ID" \
  ".requirements[] | select(.chapter_id == \$cid and (${LEVEL_FILTER})) | \"[L\(.L)] \(.req_id): \(.req_description)\"" \
  /tmp/asvs-latest.json

COUNT=$(jq --arg cid "$CHAPTER_ID" \
  "[.requirements[] | select(.chapter_id == \$cid and (${LEVEL_FILTER}))] | length" \
  /tmp/asvs-latest.json)

echo ""
echo "Controls found: ${COUNT}"
