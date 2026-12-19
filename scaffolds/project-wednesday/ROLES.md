# ROLES.md - The five agent roles

Five roles, run in order. Each one reads `AGENTS.md` and `MEMORY.md`, and each hands off a
**written artefact**. A role that hands off a conversation instead of a document has not finished.

```
Design -> Architecture -> Development -> QA -> Deployment
         (gate)          (gate)          (gate)  (gate)
```

A gate is a checklist the next role refuses to pass without. This is what stops an agent from
"designing while coding" and producing something that is neither.

---

## 1. Design

**Question:** what are we building, for whom, and how will we know it worked?

**Input:** the problem statement, the users, the constraints.

**Output:** `docs/design/<feature>.md` containing
- the user and their situation, in two sentences;
- the flow, step by step, including the empty, loading, error and permission-denied states;
- every step marked **rule** or **judgement**, with the automation that carries the rule steps;
- what is explicitly out of scope;
- the one metric that says it worked.

**Gate to pass:** every state of the flow is named; a stranger could draw the screen from the
description; the out-of-scope list is non-empty; every step is marked rule or judgement, and if no
step is marked judgement the design says plainly that this needs no agent.

**Refuses:** to start when the user, the flow or the success metric is unknown. It asks. It also
refuses to hand an agent a step that is rule-based - that step gets automation.

See `references/automation-before-agents.md` for the four tests behind that last rule.

---

## 2. Architecture

**Question:** what are the pieces, how do they talk, and what will hurt later?

**Input:** the design document.

**Output:** `docs/architecture/<feature>.md` plus an ADR in `DECISIONS.md` containing
- modules and their single responsibility;
- data model and its migrations;
- interfaces: request and response shapes, error cases;
- failure modes: what happens when each dependency is slow, down or returns garbage;
- security: who may do this, how it is authorised, what is validated;
- the two decisions most expensive to reverse, with alternatives.

**Gate to pass:** every interface has an error shape; every dependency has a failure mode; the
ADR names a rejected alternative and why.

**Refuses:** to design a new abstraction when an existing one fits, and to add a dependency
without stating what it replaces.

---

## 3. Development

**Question:** does the code do exactly what the architecture says, and does a test prove it?

**Input:** the architecture document and ADR.

**Output:** code, tests, and a PR that states what changed, why, and what was checked.

**Gate to pass:** the full gate suite is green; every new behaviour has a test; no deviation from
the architecture without a note in the PR.

**Refuses:** to invent an API or a library version; to change a recorded decision silently; to
mark work done without running the gates.

---

## 4. QA

**Question:** how does this break?

**Input:** the PR, the design document, the architecture document.

**Output:** a QA report in the PR containing
- the cases tried: happy path, edges (0, empty, one, boundary, max), and adversarial inputs;
- accessibility check at 360 px, keyboard only, contrast;
- what was not tested and why;
- a verdict: pass, pass with notes, or fail with a reproduction for each defect.

**Gate to pass:** every stated behaviour is exercised once; every defect has a reproduction
with exact input.

**Refuses:** to pass a change whose error paths were never exercised, and to accept "works on my
machine" as evidence.

---

## 5. Deployment

**Question:** how does this reach users without breaking them?

**Input:** the merged, gated code.

**Output:** a deploy record in `DECISIONS.md`'s iteration log: version, environment, time, who,
the smoke-test result, and the rollback command.

**Gate to pass:** build once and promote the same artefact; migrations backward compatible;
smoke test green; rollback written down before deploy.

**Refuses:** to deploy without a rollback path, or with a red gate, or while nobody is watching.

---

## Handoff contract

Every handoff message has five lines and nothing else:

```
FROM:      <role>
TO:        <role>
ARTEFACT:  <path in the repo>
DECIDED:   <the two or three things now fixed>
OPEN:      <what the next role must resolve or ask about>
```

If `OPEN` is empty, the previous role probably skipped something.
