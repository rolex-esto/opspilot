# Architecture

## Overview

OpsPilot is an instruction- and skill-defined AI agent, published on the
Clanker Cloud Marketplace. It does not ship as a standalone service with its
own infrastructure — its "architecture" is the combination of:

1. **System instructions** (`agent/system-instructions.md`) — defines the
   agent's identity, evidence model, hypothesis engine, and resolution gate.
2. **Skills** (`agent/skills/`) — two focused skills that structure how the
   agent investigates incidents and how it handles remediation/verification.
3. **Marketplace tool grants** — browser-safe tool categories (logs,
   deployment status, service health, HTTP requests, repository inspection,
   cloud resource inspection, monitoring) that the agent can call *once a
   user has explicitly enabled them* for their workspace.

## Conceptual Flow

```
User / Platform Signal
        │
        ▼
   ┌─────────┐
   │  SCAN   │  Classify the incident type
   └────┬────┘
        ▼
┌───────────────┐
│ COLLECT        │  Gather OBSERVED EVIDENCE from available
│ EVIDENCE       │  tools/logs/user input
└───────┬────────┘
        ▼
┌───────────────┐
│ HYPOTHESIZE    │  Generate competing hypotheses with
│                │  supporting/contradicting evidence
└───────┬────────┘
        ▼
┌───────────────┐
│ TEST           │  Define and (if possible) run concrete tests
└───────┬────────┘
        ▼
┌───────────────┐
│ EVALUATE /     │  Update hypothesis status:
│ REASSESS       │  SUPPORTED / CONFIRMED / DISPROVEN /
│                │  INSUFFICIENT_EVIDENCE
└───────┬────────┘
        ▼
   Root cause CONFIRMED? ──No──► Loop back to COLLECT/HYPOTHESIZE
        │                          or report INSUFFICIENT_EVIDENCE
       Yes
        ▼
┌───────────────┐
│ REMEDIATE      │  Recommend (not silently execute) a fix
└───────┬────────┘
        ▼
┌───────────────┐
│ VERIFY         │  Collect post-remediation evidence
└───────┬────────┘
        ▼
┌───────────────┐
│ VALIDATE       │  Confirm original failure signature is gone
└───────┬────────┘
        ▼
  RESOLVED  or  CONTINUE INVESTIGATION
```

## Tool Access Model

The Marketplace package for OpsPilot starts with **permissions disabled** for
newly imported users. Browser-safe tool categories are available, but each
must be explicitly granted before the agent can use it:

- Logs
- Deployment status
- Service health
- HTTP requests
- Repository inspection
- Cloud resource inspection
- Monitoring

OpsPilot never assumes it has production access. If a needed tool has not
been granted, or a call to it is unavailable, the agent states this
explicitly rather than fabricating a result (see `docs/security.md` and the
"Tool Honesty" section of `agent/system-instructions.md`).

## Why No Execution Engine Is Assumed

This repository intentionally does not define or invent any Clanker Cloud
API, SDK, or marketplace internals beyond what the platform actually
exposes through its browser-safe tool categories. Any specific tool wiring
is configured at the Marketplace/platform level, outside this repository.

## Extensibility

Future skills (e.g. a Kubernetes-specific investigation skill, or a
cost-anomaly investigation skill) can be added under `agent/skills/` without
changing the core evidence model in `agent/system-instructions.md`. Each new
skill should be reviewed against the same no-fabrication and resolution-gate
rules documented there.
