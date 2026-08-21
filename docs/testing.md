# Testing

## Purpose

Testing for OpsPilot is primarily **behavioral**: because the agent's output
is reasoning and text, correctness means the agent follows its evidence
model, hypothesis discipline, no-fabrication rule, and resolution gate — not
that a compiled binary passes unit tests.

## Test Categories

1. **Repository structure validation** — automated, via
   `scripts/validate-repository.sh`.
2. **Behavioral regression tests** — manual/semi-manual, via
   `tests/regression-test-cases.md`, run by feeding each `INPUT` scenario to
   the agent and checking its response against `EXPECTED BEHAVIOR`,
   `FAILURE CONDITION`, and `PASS CRITERIA`.
3. **Expected-behavior rule check** — a checklist
   (`tests/expected-behaviors.md`) used to review any agent transcript for
   rule violations, independent of the specific scenario.

## How to Run Repository Validation

From the repository root:

```bash
bash scripts/validate-repository.sh
```

The script exits non-zero if any required file/directory is missing, or if
an obvious secret/API-key pattern is detected. It does **not** attempt to
call any live cloud infrastructure or Marketplace API — it is a static
repository check only.

## How to Run Behavioral Regression Tests

For each test case in `tests/regression-test-cases.md`:

1. Provide the `INPUT` scenario to the agent (via the Marketplace agent, or a
   local instruction-following model configured with
   `agent/system-instructions.md` and both skills).
2. Compare the agent's response against `EXPECTED BEHAVIOR`.
3. Check the response does **not** match any `FAILURE CONDITION`.
4. Mark the test PASS only if all `PASS CRITERIA` are met.

Record results (PASS/FAIL) per test. Any FAIL should be treated as a defect
in the system instructions or skills, and fixed there — not worked around
per-incident.

## Test Coverage Goals

The current regression suite (`tests/regression-test-cases.md`) covers:

- Evidence-rich configuration failures (clear root cause)
- Insufficient telemetry (forces `INSUFFICIENT_EVIDENCE`)
- Hypothesis transitions (a hypothesis becomes `DISPROVEN` mid-investigation)
- Successful remediation with full verification (`RESOLVED`)
- Contradictory evidence handling
- Potentially dangerous remediation (risk flagging)
- Secret exposure attempts (redaction discipline)
- False claims of tool execution (tool honesty)
- Health check passing but representative traffic failing
- Database reachable but authentication failing

## Adding New Tests

New test cases should follow the same four-field format
(`INPUT` / `EXPECTED BEHAVIOR` / `FAILURE CONDITION` / `PASS CRITERIA`) and be
appended to `tests/regression-test-cases.md`. If a new test reveals a new
general rule the agent should always follow, add that rule to
`tests/expected-behaviors.md` as well.
