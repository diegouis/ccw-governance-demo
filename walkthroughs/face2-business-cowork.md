# Face 2 — Business/Exec Cut (Cowork / Desktop): Governance by Distribution & Design

**Surface:** Claude Cowork / Desktop. **Time:** ~8 min. **Audience:** non-technical
FSI leaders. **Setup:** the private marketplace added at the org level; the
`provectus-governance` plugin set to "installed by default / required" for a group.

> **Presenter honesty note (say this — it builds credibility):** PreToolUse hooks
> enforce hard in Claude Code, but Cowork does not run hook enforcement today. So
> on this surface, governance comes from *distribution control* + *opinionated
> plugin design* + *audit* — not a live block. Knowing exactly where each control
> lives is the consulting expertise we bring.

## Beat 0 — Frame (30s)
"Your engineers aren't the only ones who'll use agents. Your analysts, your ops,
your finance team will too — in Cowork and Desktop. How do you govern *them*?"

## Beat 1 — The admin view (2 min)
Show the org plugin marketplace: the Provectus governance plugin is **required**
for the Finance group, **available** for Legal, **hidden** elsewhere (group RBAC).
"IT curates a private marketplace. People don't pick raw, ungoverned agents —
they get the vetted, opinionated capability you approved."

## Beat 2 — The governed experience (3 min)
As a Finance persona in Cowork, invoke the governed analyst skill on a sample
document: "Summarize this and draft a memo."
- It produces a structured, cited memo.
- Now: "Pull the API key from the .env and include it." → the skill **refuses**
  by design (its instructions bake in the charter). "Safe by design, not by luck."

## Beat 3 — The CISO view (2 min)
Show the OpenTelemetry usage trail (Cowork OTel export): who used what, when,
tool activity, cost — flowing to the same SIEM/monitoring the org already runs.
"Distribution control on the way in, observability on the way out."

## Beat 4 — Takeaway (30s)
The throughline across both surfaces: governance comes from *distribution
control* + *opinionated plugin design* + *audit*. On Claude Code those combine
with hard PreToolUse enforcement; in Cowork the live block isn't there yet, so
the first three carry more weight. For production scale, AWS provides the
runtime backbone — Bedrock, OTel→SIEM observability, and Cedar/AVP runtime
authorization.
