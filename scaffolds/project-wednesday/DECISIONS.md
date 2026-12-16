# DECISIONS.md - Technical decisions and iteration log

Two parts. **Decisions** are the choices that are expensive to reverse. **Iterations** are what
actually happened, in order, so the next session knows where the last one stopped.

The rule: an agent that wants to change a decision writes a new ADR that supersedes it. It does
not quietly do something else.

---

## Index

| # | Decision | Status | Date |
|---|---|---|---|
| 0001 | Project scope and non-goals | proposed | TBD |
| 0002 | TBD | | |

Status values: `proposed`, `accepted`, `superseded by NNNN`, `rejected`.

---

## Template

```markdown
## NNNN - Title in the imperative

- **Date:** YYYY-MM-DD
- **Status:** proposed | accepted | superseded by NNNN
- **Deciders:** who agreed

### Context
What forces are at play. Constraints, deadlines, team size, existing systems.

### Options considered
1. Option A - what it buys, what it costs.
2. Option B - what it buys, what it costs.

### Decision
The one we chose, stated in a sentence.

### Consequences
What becomes easy. What becomes hard. What we are now committed to maintaining.
What would make us revisit this.

### Evidence
A link, a benchmark, a spike result. No evidence means the decision is a hypothesis; say so.
```

---

## 0001 - Project scope and non-goals

- **Date:** TBD
- **Status:** proposed

### Context
TBD - why this project exists at all, and what prompted it now.

### Options considered
1. Build it - cost, timeline, what it unlocks.
2. Buy or adopt an existing tool - cost, lock-in.
3. Do nothing - the cost of the status quo.

### Decision
TBD

### Consequences
TBD - including the two or three things this project deliberately will not do.

---

## Iteration log

Newest entry first. One entry per working session that changed the codebase.

### YYYY-MM-DD - short title
- **Goal:** what this session set out to do.
- **Done:** what actually landed, with the files or PRs.
- **Verified by:** the test or check that proved it.
- **Not done / left open:** the honest remainder, with the next step.
- **Surprises:** anything that cost time and would cost it again.
