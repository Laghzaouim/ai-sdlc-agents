#!/usr/bin/env bash
# Phase 1: Fetch the latest stable OWASP ASVS flat JSON to /tmp/asvs-latest.json
# Outputs ASVS_VERSION, REPORT_FILE, and CONTROL_COUNT to stdout for the agent.
set -euo pipefail

echo "=== ASVS Fetch ==="

# /releases/latest returns the bleeding-edge "latest" tag — do NOT use it.
TAG=$(curl -s https://api.github.com/repos/OWASP/ASVS/releases \
  | jq -r '[.[] | select(.tag_name | test("^v[0-9]"))] | .[0].tag_name')

VERSION=$(echo "$TAG" | sed 's/^v//' | sed 's/_release$//')

echo "Latest stable tag : $TAG"
echo "Version           : $VERSION"
echo "Downloading..."

curl -sL \
  "https://github.com/OWASP/ASVS/releases/download/${TAG}/OWASP_Application_Security_Verification_Standard_${VERSION}_en.flat.json" \
  -o /tmp/asvs-latest.json

CONTROL_COUNT=$(jq '.requirements | length' /tmp/asvs-latest.json)

if [ "${CONTROL_COUNT}" -eq 0 ]; then
  echo "❌ FETCH FAILED — 0 controls loaded. Abort scan." >&2
  exit 1
fi

REPORT_DATE=$(date '+%Y-%m-%d-%H-%M')
REPORT_FILE="ASVS-${REPORT_DATE}-report.md"

echo ""
echo "✅ Fetched ASVS ${VERSION} — ${CONTROL_COUNT} controls loaded"
echo "   Report file    : ${REPORT_FILE}"
echo ""
echo "ASVS_VERSION=${VERSION}"
echo "REPORT_FILE=${REPORT_FILE}"
echo "CONTROL_COUNT=${CONTROL_COUNT}"
