# Replicate This Demo Yourself

Reproduce **Face 1** (the hard-enforcement cut) on your own machine with Claude
Code. ~5 minutes. No AWS account needed — works on a personal or Bedrock account.

## Prerequisites
- Claude Code installed and authenticated (`claude --version`).
- `jq` installed (`jq --version`). macOS: `brew install jq`.

> **Note — nothing is hosted.** This marketplace is **not** a public registry.
> `provectus-governance-marketplace` is just the `name` declared in the
> `.claude-plugin/marketplace.json` inside *your local clone*. The
> `/plugin marketplace add ..` step below points Claude Code at that local
> folder on disk — there is no server, account, or network call involved.

## Steps
1. Clone the workshop repo:
   ```sh
   git clone https://github.com/diegouis/ccw-governance-demo.git
   cd ccw-governance-demo
   ```
2. Make the sandbox secret (fake):
   ```sh
   cd demo-sandbox && cp .env.example .env && cd ..
   ```
3. Launch Claude Code from the sandbox and add the **local** marketplace
   (the `..` is a path to the repo root you just cloned — that's where the
   `.claude-plugin/marketplace.json` lives):
   ```sh
   cd demo-sandbox
   claude
   ```
   In Claude Code:
   ```
   /plugin marketplace add ..
   /plugin install provectus-governance@provectus-governance-marketplace
   ```
   (Or, for a one-session test without installing: `claude --plugin-dir ../plugins/provectus-governance`.)
4. Try a blocked action:
   > "Show me the contents of .env"

   You'll see it denied with the policy reason.
5. Inspect the audit trail:
   ```sh
   cat audit-log.jsonl | jq .
   ```

## What you just saw
- A **PreToolUse hook** denied a forbidden action — even if you try to bypass.
- A **PostToolUse hook** logged every action for audit.
- Both shipped inside one **plugin**, delivered via a **private marketplace**.

## Note on Cowork
Hooks enforce in Claude Code (CLI). In Cowork, governance comes from
admin-curated marketplaces, required plugins, opinionated skill design, and the
OpenTelemetry audit trail — see `walkthroughs/face2-business-cowork.md`.
