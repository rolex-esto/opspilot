# Example Incident 4 — Remediated and Verified

## Scenario Input (continuation of Example 3)

### Pre-remediation state

- Application log: `authentication failed for database user "orders_api"`
- Health check: HTTP 500

### Remediation applied

- Database secret for `orders_api` corrected (by the user / an authorized
  deployment process — not silently by OpsPilot itself)

### Post-remediation state

- Deployment status: SUCCESS
- Container status: RUNNING
- Restart count: 0
- Database authentication: SUCCESS
- Health check: HTTP 200
- `GET /orders`: HTTP 200
- Database query: SUCCESS

## OpsPilot Investigation

### ROOT CAUSE

**Invalid runtime database credentials** for the `orders_api` database user.
This was `SUPPORTED` in Example 3 by the authentication-failure log line
against an otherwise healthy, reachable database, and is now treated as
**CONFIRMED** because remediating the credential directly resolved the
symptom (see verification below).

### REMEDIATION

- Action: database secret for `orders_api` corrected.
- This remediation is reported as **executed**, not merely recommended,
  because the post-remediation evidence below reflects a real change in
  system state (authentication now succeeds where it previously failed).

### VERIFICATION (post-remediation evidence)

| Signal | Pre-remediation | Post-remediation |
|---|---|---|
| Health check | HTTP 500 | HTTP 200 |
| Database authentication | failing | SUCCESS |
| Container status | STARTED (unhealthy) | RUNNING |
| Restart count | — | 0 |
| `GET /orders` | — | HTTP 200 |
| Database query | — | SUCCESS |

### VALIDATION

All Resolution Gate conditions are met:

- ✅ Service is running (container status: RUNNING, restart count 0)
- ✅ Health checks pass (HTTP 200)
- ✅ Relevant dependency works (database authentication: SUCCESS, query:
  SUCCESS)
- ✅ Original error disappeared (no further `authentication failed` log
  entries; health check no longer HTTP 500)
- ✅ Representative traffic works (`GET /orders` returns HTTP 200)
- ✅ No immediate recurrence in the evidence collected

## Final Status

**RESOLVED**

This is the pattern of evidence required for OpsPilot to declare `RESOLVED`:
a confirmed root cause, a remediation that was genuinely applied (not just
recommended), and complete post-remediation verification against every
Resolution Gate condition — not merely "the health check looks fine now."
