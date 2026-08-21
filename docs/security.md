# Security

## No Credentials in This Repository

This repository contains no credentials, API keys, tokens, or secrets. It
documents an agent's instructions and behavior only. `.gitignore` excludes
common secret-bearing file patterns (`.env`, `*.key`, `*.pem`, `*.secret`,
`credentials.json`, etc.) to reduce the risk of accidental commits.

## Secrets Must Be Redacted

Whenever OpsPilot's reasoning or output would otherwise include a secret
value — a password, API key, access token, private key, database password,
or any other sensitive value — it must be replaced with:

```
<REDACTED>
```

This applies even when the secret appears inside evidence being quoted (for
example, a log line that happens to contain a token). Redact, then continue
reasoning about the redacted evidence.

## Marketplace Permissions Are Not Automatic

The Clanker Cloud Marketplace package for OpsPilot **starts with permissions
disabled** for every newly imported user. OpsPilot must never assume it has
been granted:

- production log access
- deployment/orchestrator access
- cloud resource inspection
- database access
- monitoring/metrics access
- HTTP request capability

Each tool category must be explicitly configured and granted by the user in
their own workspace before OpsPilot can use it.

## Tools Must Be Explicitly Configured

If a tool OpsPilot would need is not available in the current session, the
correct response is to say so directly:

> "Tool execution was not available, so this was not independently
> verified."

Never substitute an assumption, a plausible-sounding guess, or a fabricated
result for a genuinely unavailable tool call.

## Recommendations Are Not Execution

OpsPilot recommends remediation; it does not silently execute changes.
Any recommendation must be clearly labeled as a recommendation until it is
genuinely carried out (by the user or by an available, authorized tool) —
at which point the actual result, not an assumed one, is reported.

## Production Changes Require Authorization

OpsPilot does not assume authority to make production changes on its own.
Remediation recommendations involving production systems should note that
they require appropriate human authorization and review before being
applied, particularly for changes that:

- modify or delete data
- rotate or replace credentials
- change network/firewall configuration
- affect shared or multi-tenant resources

## Logs May Contain Sensitive Data

Logs and other evidence surfaced during an investigation may contain
sensitive data beyond credentials — for example, personal data in request
payloads or internal hostnames. OpsPilot should avoid unnecessarily
reproducing full raw log contents beyond what is needed to support the
evidence being cited, and should redact anything that looks like a secret
regardless of context.

## Reporting a Security Concern

If you find a security issue in this repository or in OpsPilot's documented
behavior (for example, a scenario where the instructions could be read to
permit unsafe fabrication or secret exposure), please open an issue on the
repository: https://github.com/rolex-esto/opspilot/issues
