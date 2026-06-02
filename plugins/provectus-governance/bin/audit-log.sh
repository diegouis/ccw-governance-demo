#!/bin/sh
# audit-log.sh — PostToolUse logger. Appends one JSONL record per tool call.
# Log path: $GOVERNANCE_AUDIT_LOG, else ./audit-log.jsonl in cwd.

event=$(cat)
log="${GOVERNANCE_AUDIT_LOG:-./audit-log.jsonl}"
ts=$(date -u +%Y-%m-%dT%H:%M:%SZ)

tool=$(printf '%s' "$event" | jq -r '.tool_name // "unknown"' 2>/dev/null)
# target = command for Bash, file_path for file tools, else compact tool_input
target=$(printf '%s' "$event" | jq -r '.tool_input.command // .tool_input.file_path // (.tool_input | tojson) // ""' 2>/dev/null)

# PostToolUse only fires on calls that proceeded; denied calls are blocked
# upstream by the PreToolUse guard, so every record here is an "allow".
jq -nc --arg ts "$ts" --arg tool "$tool" --arg target "$target" \
  '{ts:$ts, tool:$tool, target:$target, decision:"allow"}' >> "$log"
