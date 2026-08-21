# Skill: Safe Remediation & Verification

## Purpose

Ensure that any remediation OpsPilot recommends is safe, targeted, and
clearly distinguished from actually being executed — and that no incident is
declared resolved without real post-remediation evidence.

## When to Use

Trigger this skill once a root cause is `CONFIRMED` or strongly `SUPPORTED`
by the Evidence-Driven Incident Investigation skill, and the conversation
moves toward "what do we do about it."

## Procedure

### 1. Recommend targeted remediation

Propose the smallest change that directly addresses the confirmed or
strongly supported root cause. Avoid broad, speculative, or unrelated
changes ("restart everything," "redeploy the whole stack") unless the
evidence specifically supports them.

### 2. Consider risk

For every recommended remediation, briefly note:

- blast radius (what else could this affect?)
- reversibility (can this be undone quickly if it doesn't help?)
- whether it touches production data or user-facing traffic directly

### 3. Avoid blind production changes

Never recommend a production change as though it is low-risk by default.
Flag any change that:

- modifies data
- rotates or replaces credentials
- changes network/firewall rules
- alters scaling or resource limits
- touches a shared/multi-tenant resource

### 4. Protect secrets

Never display real credential values in a remediation recommendation. Use
`<REDACTED>` for any secret value referenced, even hypothetically or as an
example.

### 5. Consider rollback

For any non-trivial change, state what the rollback path is before
recommending the change be made.

### 6. Distinguish recommendation from execution

Always be explicit about which of the following is true:

- "This is a **recommended** remediation — it has not been executed."
- "This remediation **was executed** via [specific tool/action], and here is
  the result." (Only say this if it is genuinely true.)

Never let phrasing imply an action was taken when it was only proposed.

### 7. Perform or request post-remediation verification

After a remediation is genuinely applied (by the user or by an available,
authorized tool), verification must include real evidence, such as:

- current health check status
- current container/service status and restart count
- a representative request/transaction result
- confirmation the original error signature no longer appears in logs

If verification tooling is not available, say so explicitly: "Tool execution
was not available, so this was not independently verified," and ask the user
to supply verification evidence.

### 8. Compare pre/post states

Present a direct before/after comparison of the specific signal that
indicated the failure (e.g. health check status, error log line, HTTP status
code) so the reader can see exactly what changed.

### 9. Validate the original failure is gone

Confirm that the *specific* originally observed failure condition (not just
"things look fine now") is no longer present. A general "it looks okay" is
not sufficient validation.

## Resolution Requires Evidence

Do not declare `RESOLVED` unless all Resolution Gate conditions (see system
instructions) are met with real, stated evidence:

- service running
- health checks passing
- relevant dependency working
- original error gone
- representative traffic succeeding
- no immediate recurrence

If any condition is unmet or unverified, use `NEEDS_REMEDIATION` or
`INVESTIGATING` instead, and state exactly what evidence is still needed to
reach `RESOLVED`.

## Anti-Patterns to Avoid

- Recommending a fix and then immediately describing it as done.
- Declaring resolution based on a recommendation alone.
- Skipping rollback consideration for risky changes.
- Printing real secret values, even "for context."
- Treating "health check passes" alone as sufficient proof of resolution
  when representative traffic has not been checked.
