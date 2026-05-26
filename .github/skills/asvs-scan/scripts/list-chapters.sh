#!/usr/bin/env bash
# List all chapters discovered in the fetched ASVS JSON.
# Run AFTER fetch-asvs.sh. Reads /tmp/asvs-latest.json.
# Output format: CHAPTER_ID TAB CHAPTER_NAME (one per line, sorted)
set -euo pipefail

if [ ! -f /tmp/asvs-latest.json ]; then
  echo "❌ /tmp/asvs-latest.json not found. Run fetch-asvs.sh first." >&2
  exit 1
fi

echo "=== Chapters in fetched ASVS JSON ==="
jq -r '.requirements | map({chapter_id, chapter_name}) | unique_by(.chapter_id) | sort_by(.chapter_id) | .[] | "\(.chapter_id)\t\(.chapter_name)"' \
  /tmp/asvs-latest.json

CHAPTER_COUNT=$(jq '[.requirements | map({chapter_id}) | unique_by(.chapter_id)] | .[0] | length' /tmp/asvs-latest.json)
echo ""
echo "Total chapters: ${CHAPTER_COUNT}"
