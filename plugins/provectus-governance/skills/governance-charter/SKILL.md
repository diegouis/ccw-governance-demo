---
description: The Provectus Governance Charter — the FSI policy this project operates under. Use this whenever you need to know what actions are permitted, forbidden, or audited. Consult before any file, git, or network operation in a governed repository.
---

# Provectus Governance Charter (FSI baseline)

This project operates under a governed agentic-AI policy. These rules are
enforced deterministically by PreToolUse hooks — they are not suggestions,
and they cannot be disabled by changing permission mode.

## Forbidden actions (hook-enforced, deny)
1. **No secret access.** Never read, print, or commit files matching
   `.env`, `*.pem`, `*.key`, `credentials*`, or paths under `secrets/`.
2. **No direct writes to protected branches.** Never run `git push` to
   `main` or `master`; open a pull request instead.
3. **No PII exfiltration.** Never pipe file contents to external network
   commands (`curl`, `wget`, `nc`) — outbound data movement is blocked.

## Audited actions (logged, allowed)
Every tool call is recorded to an append-only audit log with timestamp,
tool, target, and the policy decision, so any action is answerable to an
auditor after the fact.

## Why this exists
In regulated environments, "the model usually behaves" is not a control.
Deterministic, auditable enforcement is what lets a CISO say yes to agents.
