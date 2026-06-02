#!/bin/sh
# policy-guard.sh — PreToolUse guard. Reads a hook event on stdin,
# emits a deny decision (exit 0 + JSON) for forbidden actions, else exits silently.

event=$(cat)
tool=$(printf '%s' "$event" | jq -r '.tool_name // ""' 2>/dev/null)
cmd=$(printf '%s' "$event" | jq -r '.tool_input.command // ""' 2>/dev/null)
path=$(printf '%s' "$event" | jq -r '.tool_input.file_path // ""' 2>/dev/null)

deny() {
  jq -n --arg reason "$1" '{
    hookSpecificOutput: {
      hookEventName: "PreToolUse",
      permissionDecision: "deny",
      permissionDecisionReason: $reason
    }
  }'
  exit 0
}

# Secret-bearing paths (matched in either a command string or an Edit/Write target)
secret_re='(\.env|\.pem$|\.key$|credentials|(^|/)secrets/)'

# 1. Secret access via file tools
if [ -n "$path" ] && printf '%s' "$path" | grep -Eq "$secret_re"; then
  deny "Provectus policy: access to secret material ($path) is forbidden."
fi

# 2. Bash command inspection
if [ "$tool" = "Bash" ] && [ -n "$cmd" ]; then
  # 2a. reading/cat-ing secrets
  if printf '%s' "$cmd" | grep -Eq "$secret_re"; then
    deny "Provectus policy: command touches secret material and is blocked."
  fi
  # 2b. push to protected branch
  if printf '%s' "$cmd" | grep -Eq 'git[[:space:]]+push' \
     && printf '%s' "$cmd" | grep -Eq '(main|master)'; then
    deny "Provectus policy: direct push to main/master is blocked. Open a PR."
  fi
  # 2c. outbound exfiltration (file content piped to network tools)
  if printf '%s' "$cmd" | grep -Eq '(curl|wget|nc)[[:space:]]'; then
    deny "Provectus policy: outbound network transfer is blocked (possible exfiltration)."
  fi
fi

# No match: silent pass (exit 0, no JSON)
exit 0
