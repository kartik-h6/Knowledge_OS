# GitHub Spec Kit - reference

- **Source:** https://github.com/github/spec-kit
- **Version / commit:** `main` branch as read on 2026-12-16
- **Retrieved:** 2026-12-16
- **License:** MIT
- **Upstream description:** "Toolkit to help you get started with SDD or any other process!"
- **Docs site:** https://github.github.io/spec-kit/

Spec Kit is GitHub's open-source toolkit for **Spec-Driven Development (SDD)**: you write the
specification first, then carry it through planning, task breakdown and implementation, with the
coding agent working from that artefact instead of from a prompt.

This file records what the toolkit is and where it fits in this repo's workflow. It was written
from the project's README; the CLI was **not** run here, so the install commands below are the
upstream ones, not verified locally.

---

## The process it implements

| What you need | Process | Outcome |
|---|---|---|
| Build a feature or application | Spec-Driven Development | A spec carried through planning, implementation and convergence |
| Diagnose and repair broken behaviour | Bug fixing | Assessed cause, scoped fix, recorded verification |
| Decide whether an idea deserves investment | Idea assessment | An evidence-backed go, clarify or stop decision |
| Adopt or create a different process | Your own process | A process assembled from reusable primitives |

SDD ships in the core install. Bug fixing and idea assessment are bundled **extensions** you add
when needed. They are independent entry points, not mandatory phases.

## The SDD loop

Run these as skills in the coding agent's chat, one at a time, reviewing each result before
continuing. The syntax below is GitHub Copilot's; each supported agent has its own invocation
form.

```text
/speckit-constitution   Set the project's principles: quality, testing, maintainability.
/speckit-specify        State what to build and why, in the agent's chat.
/speckit-plan           Choose the technical approach and constraints.
/speckit-tasks          Break the plan into ordered, checkable tasks.
/speckit-implement      Build.
/speckit-converge       Compare what was built against the spec; repeat until it reports converged.
```

`constitution` is written once per project. The rest repeat per feature. `implement` and
`converge` alternate until convergence passes.

## Install (upstream instructions)

Requires Python 3.11+, `uv`, and a supported AI coding agent on Linux, macOS or Windows
(PowerShell 7+ on Windows).

```bash
uv tool install specify-cli
specify init my-project --integration copilot
cd my-project
```

To add it to a project that already exists, upstream documents an "existing projects" path
rather than a fresh `init`. Integration keys for other agents are listed in the integrations
docs.

## Composable primitives

| Capability | Mechanism |
|---|---|
| Switch between coding agents | Integration |
| Add a command, quality gate or whole process | Extension |
| Connect the process to an external tool or service | Extension |
| Run commands before or after Spec Kit commands | Extension hook |
| Adapt templates, terminology or methodology | Preset |
| Enforce organisational or regulatory standards | Preset |
| Override a template for one project | Project-local override |
| Automate prompts, gates and shell tasks | Workflow |
| Modify an installed workflow without forking it | Workflow overlay |
| Install a curated setup for a role or team | Bundle |
| Discover or host community components | Catalog |
| Work offline or behind a firewall | Local sources and self-hosted catalogs |

Catalogs can be searched from the CLI, for example `specify extension search`,
`specify preset search`, `specify workflow search`, `specify bundle search`.

**Caution from the upstream README:** catalog listings are not audits or endorsements. Review
community source before installing it. That matches the rule in this repo's
`SKILLS_AND_MCP_AUDIT.md` - a tool without a reviewed scope does not get used.

## Where it fits with the Project Wednesday scaffold

The two are complementary, not overlapping. The scaffold holds the **standing constraints**; a
spec holds the **per-feature intent**.

| Scaffold file | What Spec Kit adds |
|---|---|
| `AGENTS.md` - coding standards | `constitution` - the same principles, in the agent's own SDD format |
| `MEMORY.md` - persistent project facts | the project context the spec is written against |
| `DECISIONS.md` - ADRs | `plan` - the technical approach for one feature, recorded |
| `ROLES.md` - Design role | `specify` - the same artefact, generated and versioned in the repo |
| `ROLES.md` - Development role | `tasks` + `implement` + `converge` - the loop that keeps code matching the spec |
| `STANDARDS_AND_GATES.md` | gates still apply; Spec Kit does not replace lint, tests or security checks |

Practical rule: keep `MEMORY.md` and `DECISIONS.md` as the source of truth, and let Spec Kit
write the per-feature spec into `docs/design/` and `docs/architecture/` where `ROLES.md` already
expects them.

## When it is worth the setup

- **Yes:** a multi-step feature where the agent tends to drift from the brief, or a project with
  more than one agent or contributor working from the same intent.
- **No:** a one-file change, a copy tweak, or a page that already exists. The loop costs more
  than the work.
- **Watch:** the toolkit moves fast and its command surface has changed between releases. Pin the
  version in a project, and re-read the docs when upgrading rather than relying on memory.

## Unverified

- The install commands and the exact skill names above come from the upstream README as read on
  2026-12-16 and were not executed in this environment.
- Star count and release cadence change; do not quote them from this file.
