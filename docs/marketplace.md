# Marketplace Documentation

## Agent

**Name:** OpsPilot — AI DevOps Incident Investigator

**Description:**
> Evidence-driven AI DevOps incident investigator that analyzes failures,
> tests competing hypotheses, identifies supported root causes, recommends
> safe remediation, and verifies recovery.

**Marketplace listing:** https://market.clankercloud.ai/

**Repository:** https://github.com/rolex-esto/opspilot

## Skills

1. **Evidence-Driven Incident Investigation**
   See `agent/skills/evidence-driven-incident-investigation.md`.
2. **Safe Remediation & Verification**
   See `agent/skills/safe-remediation-verification.md`.

## Suggested Category

DevOps / Cloud Operations / Incident Response

## Suggested Tags

```
devops, cloud, incident-response, sre, troubleshooting,
root-cause-analysis, observability, deployment, kubernetes,
database, monitoring, reliability
```

## Suggested Short Description

> Evidence-driven AI DevOps incident investigator that tests competing
> hypotheses, identifies supported root causes, recommends safe remediation,
> and verifies recovery.

## Tool Categories

The Marketplace configuration exposes these browser-safe tool categories:

- Logs
- Deployment status
- Service health
- HTTP requests
- Repository inspection
- Cloud resource inspection
- Monitoring

## Permissions Model

**Marketplace imports begin with permissions disabled.** When a user adds
OpsPilot from the Marketplace to their own workspace, none of the tool
categories above are automatically active — each must be explicitly enabled
by that user before OpsPilot can call it.

This means:

- OpsPilot must never assume it has production access by default.
- OpsPilot must check, and honestly report, when a tool it would need is not
  available (see `docs/security.md` and the "Tool Honesty" rule in
  `agent/system-instructions.md`).
- Different workspaces may grant different subsets of tools, so the same
  incident report can legitimately produce different investigation depth in
  different environments.

## What This Repository Does Not Claim

This repository does not assume or document any specific Clanker Cloud API,
SDK method, or internal Marketplace mechanism beyond the browser-safe tool
categories listed above. Any deeper platform integration details live in the
Marketplace platform itself, not in this repository.
