# Example Incident 3 — Database Authentication Failure

## Scenario Input

- **Service:** `orders-api`
- **Environment:** production
- **Deployment status:** SUCCESS
- **Container status:** STARTED
- **Health check:** HTTP 500
- **Database status:** HEALTHY
- **Database network reachability:** SUCCESS
- **`DATABASE_URL`:** PRESENT
- **Application log:**
  ```
  authentication failed for database user "orders_api"
  ```

## OpsPilot Investigation

### OBSERVED EVIDENCE

1. Deployment status: SUCCESS
2. Container status: STARTED
3. Health check: HTTP 500
4. Database status: HEALTHY
5. Database network reachability: SUCCESS
6. `DATABASE_URL`: PRESENT (configuration check)
7. Application log: `authentication failed for database user "orders_api"`

### Hypotheses

**H1 — Database outage**
- Contradicting evidence: database status is HEALTHY, and network
  reachability SUCCEEDED.
- Status: **DISPROVEN**

**H2 — Missing `DATABASE_URL` configuration**
- Contradicting evidence: `DATABASE_URL` is confirmed PRESENT.
- Status: **DISPROVEN**

**H3 — Database authentication failure (invalid/rotated credentials, or
user permissions issue)**
- Supporting evidence: application log directly reports an authentication
  failure for the `orders_api` database user; database is otherwise healthy
  and reachable, which is consistent with a credential-level (not
  connectivity-level) problem.
- Contradicting evidence: none observed.
- Status: **SUPPORTED**

### What Remains Unconfirmed

The application log confirms *that* authentication is failing for the
`orders_api` user, but not *why* — for example, whether the credential was
recently rotated, whether the secret store is serving a stale value, or
whether the database-side user/permissions were changed. Establishing the
exact cause requires evidence this investigation does not yet have, such as:

- credential/secret rotation history for `orders_api`
- database-side user/role change history
- comparison of the secret value currently injected into the deployment vs.
  the value the database actually expects (without exposing either value —
  see `docs/security.md`)

OpsPilot will not guess which of these it is without that evidence.

## Final Status

**INVESTIGATING**

The database-authentication hypothesis is `SUPPORTED` and is the leading
explanation, but the exact credential-level cause remains unconfirmed. This
incident is not yet ready for a remediation recommendation beyond "investigate
the `orders_api` credential path" — see Example 4 for how this investigation
concludes once that evidence is collected.
