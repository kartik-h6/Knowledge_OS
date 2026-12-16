# MEMORY.md - Project knowledge and persistent context

The one page an agent reads to know what is true about this project. Keep it current: update it
in the same commit as the change it describes. If a fact here is stale, the agent will build on a
lie.

> Replace every `TBD` before the first agent session. An empty section is a decision the agent
> will make for you.

---

## 1. What this is

- **Product:** TBD - one sentence a stranger would understand.
- **Problem it solves:** TBD
- **Primary users:** TBD - who, where, on what device, on what connection.
- **What it is not:** TBD - the two or three things people wrongly assume it does.
- **Stage:** prototype / internal / beta / production.

## 2. Stack

| Layer | Choice | Version | Why |
|---|---|---|---|
| Language | TBD | | |
| Framework | TBD | | |
| Database | TBD | | |
| Hosting | TBD | | |
| Tests | TBD | | |
| CI | GitHub Actions | | |

## 3. Commands

```bash
# install
TBD
# run locally
TBD
# test
TBD
# lint + typecheck
TBD
# all gates
./scripts/gate.sh
# deploy
TBD
```

## 4. Invariants

Facts that must stay true. Breaking one is a bug even if the tests pass.

- TBD - e.g. "no patient data leaves the region", "the API never returns a stack trace",
  "every page works without JavaScript for the first render".
- Every write path is idempotent on retry.
- Timestamps are stored in UTC, rendered in the user's timezone.

## 5. Data and privacy

- **What personal data is stored:** TBD
- **Where it is stored and for how long:** TBD
- **Who can read it:** TBD
- **Deletion path:** TBD - how a user's data is actually removed.
- **Regulatory context:** TBD - e.g. DPDP Act 2023, HIPAA, none.

## 6. Environments

| Environment | URL | Branch | Notes |
|---|---|---|---|
| local | | | |
| preview | | per PR | |
| staging | | main | |
| production | | tag | |

## 7. Glossary

Terms the team uses, so agents stop inventing synonyms.

| Term | Means |
|---|---|
| TBD | |

## 8. External dependencies and their limits

Every third party, its rate limit, its failure mode, and what happens to us when it is down.

| Service | Used for | Limit | If it fails |
|---|---|---|---|
| TBD | | | |

## 9. Current focus

- **Now:** TBD
- **Next:** TBD
- **Not now:** TBD - keeps the agent from "helpfully" building it.

## 10. Known problems

Bugs and debt that are known and accepted. An agent must not silently fix these mid-task.

- TBD
