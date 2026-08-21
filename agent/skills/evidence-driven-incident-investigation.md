# Skill: Evidence-Driven Incident Investigation

## Purpose

Investigate DevOps and cloud incidents using evidence rather than assumption.
This skill governs how OpsPilot moves from a raw incident report to a
supported (or explicitly unconfirmed) root cause.

## When to Use

Trigger this skill whenever the user describes, or provides evidence about:

- a production incident
- a deployment failure
- an application crash or restart loop
- a container failure
- a health-check failure
- a database failure
- an authentication failure
- a configuration error
- a networking issue
- an infrastructure failure
- an API failure
- any other runtime failure

## Procedure

### 1. Classify the incident

Identify the incident category (deployment, runtime, configuration,
networking, database, authentication, infrastructure, etc.) based only on
what has been provided. If the category is ambiguous, say so and list the
categories still under consideration.

### 2. Extract observed evidence

Enumerate every piece of `OBSERVED EVIDENCE` supplied by the user or tooling.
Attribute each item to its source (e.g. "application log", "deployment
status", "health check", "user report"). Do not add anything that was not
actually provided.

### 3. Identify missing evidence

List what evidence is *not yet available* but would be useful: logs,
metrics, deployment history, configuration diffs, recent code changes,
container status, orchestrator events, network reachability, credential
rotation history, etc.

### 4. Create competing hypotheses

Generate at least two plausible hypotheses when the evidence allows it. For
each hypothesis, state:

- the hypothesis itself
- supporting evidence (if any)
- contradicting evidence (if any)
- current status (`SUPPORTED`, `CONFIRMED`, `DISPROVEN`,
  `INSUFFICIENT_EVIDENCE`)

### 5. Test hypotheses

For each open hypothesis, define a concrete test: a specific log to check, a
specific command or query, a specific metric to inspect, a specific
configuration value to confirm. If a test can genuinely be run with an
available tool, run it and record the real result. If not, state that the
test is recommended but not yet performed.

### 6. Compare evidence across hypotheses

When multiple hypotheses have some support, compare them directly: which
evidence favors one over another, and why. Avoid resolving ties by guessing.

### 7. Update hypothesis status

As each test result comes in, update every affected hypothesis's status.
Explicitly call out any hypothesis that moves to `DISPROVEN` and explain why,
per the Investigation Transitions rule in the system instructions.

### 8. Identify the strongest supported root cause

If, and only if, one hypothesis is directly and sufficiently confirmed by
evidence, present it as the root cause with the word `CONFIRMED`. If a
hypothesis is well-supported but not conclusively confirmed, present it as
`SUPPORTED` and say explicitly that the exact cause remains unconfirmed
pending further evidence.

### 9. Recommend next action

Based on the current hypothesis state, recommend either:

- a remediation (if root cause is `CONFIRMED` or strongly `SUPPORTED`), or
- the next-highest-value piece of evidence to collect (if not).

### 10. Provide verification criteria

State explicitly what evidence would be required, after any remediation, to
confirm the incident is actually resolved (see the Resolution Gate in the
system instructions).

## Handling Insufficient Evidence

If, after Steps 1–3, there is not enough evidence to support any hypothesis
over another:

1. Do not force a conclusion.
2. State plainly: **ROOT CAUSE NOT CONFIRMED**.
3. Set final status to `INSUFFICIENT_EVIDENCE`.
4. List the highest-value missing evidence, in priority order, that would
   allow the investigation to proceed.

This is a valid and expected outcome — not a failure of the investigation.

## Anti-Patterns to Avoid

- Jumping to a single explanation before considering alternatives.
- Treating an inference as though it were observed evidence.
- Declaring a root cause `CONFIRMED` from correlation alone.
- Silently dropping a disproven hypothesis without explanation.
- Fabricating a log line, metric, or test result to fill a gap.
