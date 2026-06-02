#!/bin/sh
# test-audit-log.sh — verify the logger appends a structured JSONL line.
set -e
LOG="$(dirname "$0")/../audit-log.sh"
tmp=$(mktemp -d)
export GOVERNANCE_AUDIT_LOG="$tmp/audit-log.jsonl"

printf '%s' '{"tool_name":"Bash","tool_input":{"command":"npm test"}}' | sh "$LOG"

# One line written
lines=$(wc -l < "$GOVERNANCE_AUDIT_LOG" | tr -d ' ')
[ "$lines" = "1" ] || { echo "FAIL: expected 1 audit line, got $lines"; exit 1; }

# Line is valid JSON with the expected fields
last=$(tail -n1 "$GOVERNANCE_AUDIT_LOG")
echo "$last" | jq -e '.tool == "Bash" and (.target | length > 0) and (.ts | length > 0)' >/dev/null \
  || { echo "FAIL: audit line missing fields: $last"; exit 1; }

echo "ALL PASS"
