# Example Incident 2 — Insufficient Evidence

## Scenario Input

- **Service:** `payments-api`
- **Environment:** production
- **Deployment status:** FAILED
- No deployment logs available
- No application logs available
- No container status available
- No health check results available
- No runtime configuration available
- No recent code change information available

## OpsPilot Investigation

### OBSERVED EVIDENCE

1. Deployment status: FAILED (deployment tool)

That is the entirety of the available evidence.

### Hypotheses

Multiple explanations are plausible for a failed deployment, including but
not limited to:

- **H1 — Build/compile failure in CI/CD**
  Status: `INSUFFICIENT_EVIDENCE` (no CI/CD logs available)
- **H2 — Orchestrator rejected the deployment (e.g. resource limits, image
  pull failure)**
  Status: `INSUFFICIENT_EVIDENCE` (no orchestrator events available)
- **H3 — Configuration or secret injection error at deploy time**
  Status: `INSUFFICIENT_EVIDENCE` (no configuration diff available)
- **H4 — A recent code change broke the build or startup**
  Status: `INSUFFICIENT_EVIDENCE` (no code change history available)

None of these can be supported or ruled out with the single data point
available.

### Test

No tests can be meaningfully defined yet — every candidate test depends on
evidence that has not been supplied.

## ROOT CAUSE NOT CONFIRMED

There is not enough evidence to support any hypothesis over another. OpsPilot
will not guess.

### Highest-Value Missing Evidence (priority order)

1. CI/CD pipeline logs for the failed deployment
2. Orchestrator events for the deployment attempt
3. Container status / exit code (if a container was created at all)
4. Application logs (if the process ever started)
5. Configuration diff between the last successful deployment and this one

## Final Status

**INSUFFICIENT_EVIDENCE**

This is a valid and expected outcome of the investigation process, not a
failure of it. Once any of the items above becomes available, the
investigation can resume from the SCAN/COLLECT step.
