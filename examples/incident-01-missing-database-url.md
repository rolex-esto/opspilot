# Example Incident 1 — Missing Database URL

## Scenario Input

- **Service:** `orders-api`
- **Environment:** production
- **Deployment status:** SUCCESS
- **Container status:** STARTED
- **Health check:** FAILED
- **Application log:**
  ```
  ERROR DATABASE_URL environment variable is undefined
  ```
- **PostgreSQL reachability:** reachable

## OpsPilot Investigation

### OBSERVED EVIDENCE

1. Deployment status: SUCCESS (deployment tool)
2. Container status: STARTED (orchestrator)
3. Health check: FAILED (health check endpoint)
4. Application log line: `ERROR DATABASE_URL environment variable is
   undefined` (application logs)
5. PostgreSQL instance: reachable (database connectivity check)

### Hypotheses

**H1 — Database outage**
- Supporting evidence: none
- Contradicting evidence: PostgreSQL is reachable
- Status: **DISPROVEN** — the database itself responds; this rules out an
  outage as the cause of the health check failure.

**H2 — Missing/unmapped `DATABASE_URL` runtime configuration**
- Supporting evidence: application log explicitly reports the variable as
  undefined; container started (so the process launched) but failed to
  reach a ready/healthy state consistent with an early configuration
  failure.
- Contradicting evidence: none observed.
- Status: **SUPPORTED**, and treated as the working root cause given the
  directness of the log evidence.

### Test

Recommended test: inspect the deployment's environment variable mapping /
secret injection configuration for `orders-api` in this environment to
confirm `DATABASE_URL` is absent or misnamed.

> Tool execution was not available in this walkthrough, so the configuration
> inspection itself was not independently verified — this remains a
> recommended next step.

### Root Cause

**Missing or unmapped `DATABASE_URL` runtime configuration** for `orders-api`
in production. This is presented as the strongly supported explanation based
on direct log evidence; it would move to `CONFIRMED` once the configuration
inspection above is actually performed and confirms the variable is absent.

### Recommended Remediation

- Add/correct the `DATABASE_URL` environment variable (or the secret
  reference that supplies it) for `orders-api` in the production
  environment configuration.
- This is a **recommendation only** — no change has been made by OpsPilot.

### Verification Criteria (for after remediation)

- Health check returns healthy.
- Application logs no longer show the `DATABASE_URL undefined` error.
- A representative `orders-api` request that depends on the database
  succeeds.

## Final Status

**NEEDS_REMEDIATION**

OpsPilot has not fixed the issue and does not claim to have done so. A
targeted remediation has been recommended, pending execution and
verification.
