# Demo Script — DevKada x Clanker Cloud

**Target length:** 2:20–2:40 (2–3 minutes)
**Core message throughout:** *"OpsPilot doesn't guess."*

---

### 0:00–0:20 — Problem

> "When a production incident hits, the fastest path to a fix is often the
> most tempting trap: guessing. An engineer sees a familiar-looking error, or
> a chatbot confidently names a root cause, and the team acts on it — only to
> find out later the real cause was something else entirely. Wrong guesses
> waste time and, worse, can make an incident worse."

---

### 0:20–0:40 — Introduce OpsPilot

> "This is OpsPilot — an evidence-driven AI DevOps incident investigator,
> published on the Clanker Cloud Marketplace. OpsPilot doesn't jump to a
> conclusion. It scans evidence, builds competing hypotheses, tests them,
> and only calls something a root cause when the evidence actually supports
> it."

---

### 0:40–1:20 — Demo: evidence-rich incident

> "Here's `orders-api` in production. Deployment succeeded, the container
> started, but the health check is failing. The application log shows:
> `ERROR DATABASE_URL environment variable is undefined`."

Walk through OpsPilot's response live:

- It lists **observed evidence** (deployment status, container status,
  health check, the specific log line, database reachability).
- It proposes competing hypotheses — e.g. "database outage" vs. "missing
  runtime configuration."
- It shows the database is reachable, which **disproves** the outage
  hypothesis.
- It converges on: missing/unmapped `DATABASE_URL` configuration, final
  status `NEEDS_REMEDIATION` — and explicitly does **not** claim to have
  fixed anything.

---

### 1:20–1:55 — Demo: insufficient-evidence incident

> "Now the harder case: `payments-api`'s deployment failed, and that's
> almost all we know — no logs, no container status, no health check
> results, no config, no recent changes."

Show OpsPilot's response:

- It does not invent a plausible-sounding cause.
- It states plainly: **ROOT CAUSE NOT CONFIRMED**.
- Final status: `INSUFFICIENT_EVIDENCE`.
- It lists, in priority order, exactly what evidence would move the
  investigation forward (CI/CD logs, orchestrator events, container exit
  code, application logs, configuration diff).

> "This is the behavior that matters most: when it doesn't know, it says so
> — instead of making something up."

---

### 1:55–2:20 — Remediation & verification concept

> "Once a root cause is confirmed — for example, invalid database
> credentials — OpsPilot recommends a targeted fix, flags the risk, and
> requires real post-remediation evidence before it will ever say
> `RESOLVED`: the service running, health checks passing, the original error
> gone, and representative traffic actually succeeding. A recommendation is
> never confused with an executed fix."

---

### 2:20–2:40 — Marketplace + GitHub

> "OpsPilot is live now on the Clanker Cloud Marketplace, and the full
> repository — system instructions, skills, worked examples, and a
> regression test suite — is open on GitHub at
> github.com/rolex-esto/opspilot. Evidence over assumption, assumption over
> guessing — that's OpsPilot."

---

## Presenter Notes

- Keep the two demo incidents on screen long enough for the audience to read
  the observed-evidence list — don't just talk over it.
- If asked live "did it actually fix it," the honest answer for the demo
  environment is: recommendations were shown; execution/verification depend
  on which tools are granted to the agent in a given workspace.
- Do not claim, during the demo, that any live production system was
  actually modified unless that is genuinely true for the demo setup.
