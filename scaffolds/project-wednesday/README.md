# Project Wednesday - Agent Engineering Scaffold

The scaffold every agent gets before it writes a line of code. It exists so an AI agent
ships production-grade software instead of confident guesses: standards are written down,
context is persistent, decisions are recorded, and nothing merges without passing a gate.

Use it as a GitHub **template repository** (the green *Use this template* button) or copy the
files into an existing repo.

---

## What is in here

| File | Purpose |
|---|---|
| `AGENTS.md` | Coding standards and engineering rules every agent must follow |
| `MEMORY.md` | Project knowledge and persistent context (stack, invariants, glossary) |
| `DECISIONS.md` | Architecture Decision Records and the iteration log |
| `WORKFLOWS.md` | Development, testing, debugging and deployment pipelines |
| `ROLES.md` | The five agent roles and the handoff contract between them |
| `STANDARDS_AND_GATES.md` | SOLID, OWASP, accessibility, tests, lint, typecheck, security gates |
| `SKILLS_AND_MCP_AUDIT.md` | Which skills and MCP servers an agent may use, and with what scope |
| `prompts/` | One kickoff prompt per role, ready to paste into the agent |
| `references/` | Verified documentation and technical specs, inside the repo |
| `.github/` | CI pipeline, pull request checklist, issue templates |
| `scripts/gate.sh` | Runs every local gate in one command |

---

## First 20 minutes on a new project

1. **Copy the scaffold** into the new repo (or use this repo as a template).
2. **Fill `MEMORY.md` first.** One page. If the stack, the users or the invariants are
   unknown, the agent will invent them.
3. **Write decision 0001** in `DECISIONS.md`: why this project exists and what it is not.
4. **Set the gates** in `STANDARDS_AND_GATES.md` to the ones this stack can actually run,
   then make `scripts/gate.sh` and `.github/workflows/ci.yml` match.
5. **Run the five roles in order.** Design, Architecture, Development, QA, Deployment. Each
   role reads `AGENTS.md` and `MEMORY.md` and hands off a written artefact, not a vibe.
6. **Delete what you do not use.** A scaffold with dead sections teaches the agent to ignore it.

---

## The rule that makes this work

An agent's output is only as good as the constraint it was given. Every file here is a
constraint:

- `AGENTS.md` constrains **how** code is written.
- `MEMORY.md` constrains **what is true** about the project.
- `DECISIONS.md` constrains **what has already been settled**, so the agent stops reopening it.
- `WORKFLOWS.md` constrains **how work moves**, so nothing is skipped under time pressure.
- `STANDARDS_AND_GATES.md` constrains **what counts as done**.
- `SKILLS_AND_MCP_AUDIT.md` constrains **what the agent may touch**.

If an agent ignores one of these, the fix is a sharper constraint, not a longer prompt.

---

## Maintenance

- Update `MEMORY.md` when a fact about the project changes, in the same commit as the change.
- Add a `DECISIONS.md` entry whenever a choice is expensive to reverse.
- Add a `references/` file when you rely on an external spec; cite the version and date.
- Review `SKILLS_AND_MCP_AUDIT.md` monthly. Permissions accumulate silently.
- Keep every file under about 300 lines. A file the agent stops reading is worse than no file.

License: MIT. Fork it and change it.
