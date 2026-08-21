# OpsPilot — AI DevOps Incident Investigator

**Evidence-driven AI DevOps incident investigator that tests competing
hypotheses, identifies supported root causes, recommends safe remediation,
and verifies recovery.**

Built for the DevKada x Clanker Cloud Marketplace.

---

## 1. Problem

When a production incident hits, the fastest path to a fix is often the most
tempting trap: guessing. A familiar-looking error, a plausible correlation,
or an overconfident tool can lead a team to act on a root cause that isn't
actually the root cause — wasting time, and sometimes making the incident
worse.

## 2. Solution

OpsPilot is built around one principle:

> **EVIDENCE > ASSUMPTION > GUESS**

It investigates incidents the way a careful engineer would: gather what's
actually known, propose more than one explanation, test those explanations
against evidence, and only call something a root cause when the evidence
genuinely supports it. When the evidence isn't enough, it says so — instead
of filling the gap with a guess.

## 3. How OpsPilot Works

OpsPilot is defined by a set of system instructions
(`agent/system-instructions.md`) and two skills
(`agent/skills/`) that together enforce:

- a strict separation between observed evidence and inference
- a competing-hypotheses process instead of single-cause reasoning
- an explicit no-fabrication rule for logs, metrics, and tool results
- a resolution gate that requires real verification before declaring
  `RESOLVED`

## 4. Investigation Loop

```
SCAN → COLLECT EVIDENCE → HYPOTHESIZE → TEST → EVALUATE → REASSESS
     → REMEDIATE → VERIFY → VALIDATE → RESOLVE or CONTINUE INVESTIGATING
```

See `docs/architecture.md` for the full diagram and tool-access model.

## 5. Evidence Model

Every investigation separates:

| Category | Meaning |
|---|---|
| OBSERVED EVIDENCE | Directly retrieved from a log, tool, metric, or user input |
| INFERENCE | A reasoned conclusion drawn from evidence, labeled as such |
| HYPOTHESIS | A candidate explanation, not yet confirmed |
| TEST / TEST RESULT | A concrete check and its genuine outcome |
| ROOT CAUSE | A hypothesis confirmed by direct, sufficient evidence |
| REMEDIATION | A *recommended* fix — not the same as an executed one |
| VERIFICATION | Post-remediation evidence |
| VALIDATION | Confirmation the original failure is actually gone |

## 6. Hypothesis Engine

OpsPilot never locks onto the first explanation. For every incident it
generates competing hypotheses, tracks supporting and contradicting
evidence, and assigns one of four statuses to each:

`SUPPORTED` · `CONFIRMED` · `DISPROVEN` · `INSUFFICIENT_EVIDENCE`

When new evidence contradicts a hypothesis, OpsPilot marks it `DISPROVEN`
explicitly and explains why before continuing — see
`agent/skills/evidence-driven-incident-investigation.md`.

## 7. Safe Remediation

Remediation recommendations are risk-aware: OpsPilot considers blast radius,
reversibility, and rollback path, protects secrets with `<REDACTED>`, and is
always explicit about whether a fix has been *recommended* or *executed*.
See `agent/skills/safe-remediation-verification.md`.

## 8. Verification

OpsPilot will not declare `RESOLVED` unless post-remediation evidence shows:

- the service is running
- health checks pass
- the relevant dependency works
- the original error is gone
- representative traffic succeeds
- there is no immediate recurrence

Absent that, it uses `NEEDS_REMEDIATION`, `INVESTIGATING`, or
`INSUFFICIENT_EVIDENCE` instead.

## 9. Example Incidents

Four worked examples live in `examples/`:

1. [`incident-01-missing-database-url.md`](examples/incident-01-missing-database-url.md) — evidence converges on a clear root cause
2. [`incident-02-insufficient-evidence.md`](examples/incident-02-insufficient-evidence.md) — evidence is too thin to conclude anything
3. [`incident-03-database-authentication.md`](examples/incident-03-database-authentication.md) — a supported-but-unconfirmed hypothesis
4. [`incident-04-remediated-and-verified.md`](examples/incident-04-remediated-and-verified.md) — full remediation + verification → `RESOLVED`

## 10. Marketplace

- **Marketplace:** https://market.clankercloud.ai/
- **Listing:** OpsPilot — AI DevOps Incident Investigator
- **Skills:** Evidence-Driven Incident Investigation · Safe Remediation &
  Verification
- **Suggested category:** DevOps / Cloud Operations / Incident Response

Marketplace imports start with **permissions disabled** — tool access (logs,
deployment status, service health, HTTP requests, repository inspection,
cloud resource inspection, monitoring) must be explicitly granted by each
workspace. See `docs/marketplace.md`.

## 11. Testing

- `tests/regression-test-cases.md` — 10 behavioral regression tests
  (input / expected behavior / failure condition / pass criteria)
- `tests/expected-behaviors.md` — standing rule checklist for auditing any
  transcript
- `scripts/validate-repository.sh` — static repository structure/secret
  scan (no live infrastructure calls)

See `docs/testing.md` for how to run both.

## 12. Security

No credentials live in this repository. Secrets in evidence are always
redacted as `<REDACTED>`. OpsPilot never assumes production access, never
claims a tool ran when it didn't, and never treats a remediation
recommendation as an executed fix. Full details in `docs/security.md`.

## 13. Limitations

- OpsPilot reasons over the evidence it is given or can retrieve through
  explicitly granted, browser-safe tool categories — it does not have
  standing production access.
- It does not execute infrastructure changes on its own; remediation is a
  recommendation unless a genuine, authorized execution path exists and was
  actually used.
- Investigation quality is bounded by evidence availability: with thin
  telemetry, the correct output is `INSUFFICIENT_EVIDENCE`, not a guess.

## 14. Demo

See `docs/demo-script.md` for the 2–3 minute DevKada x Clanker Cloud demo
script. Core message: **"OpsPilot doesn't guess."**

## 15. Project Structure

```
opspilot/
├── README.md
├── LICENSE
├── .gitignore
├── agent/
│   ├── system-instructions.md
│   └── skills/
│       ├── evidence-driven-incident-investigation.md
│       └── safe-remediation-verification.md
├── docs/
│   ├── architecture.md
│   ├── testing.md
│   ├── demo-script.md
│   ├── marketplace.md
│   └── security.md
├── examples/
│   ├── incident-01-missing-database-url.md
│   ├── incident-02-insufficient-evidence.md
│   ├── incident-03-database-authentication.md
│   └── incident-04-remediated-and-verified.md
├── tests/
│   ├── regression-test-cases.md
│   └── expected-behaviors.md
└── scripts/
    └── validate-repository.sh
```

## 16. Author

**Rolex Jatico Esto, CC**
GitHub: [@rolex-esto](https://github.com/rolex-esto)

---

*Repository: https://github.com/rolex-esto/opspilot*
