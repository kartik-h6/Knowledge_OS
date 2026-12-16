# STANDARDS_AND_GATES.md - What "done" actually means

Standards say what good code looks like. Gates say how we know. A standard with no gate is a
preference; a gate with no standard is arbitrary.

---

## 1. SOLID, in practice

| Principle | What it means here | The smell it prevents |
|---|---|---|
| Single responsibility | One reason to change per module | A file named `utils` that everything imports |
| Open/closed | Extend by adding a case, not editing the switch | A growing `if type === ...` chain |
| Liskov substitution | Implementations of an interface are interchangeable | A "fake" that throws on half its methods |
| Interface segregation | Small, purpose-shaped interfaces | One 20-method client interface |
| Dependency inversion | Domain depends on our interfaces, not vendor SDKs | `stripe.charges.create()` inside business logic |

Two supporting rules that catch most of the rest: **pure core, imperative shell** (logic takes
values, edges do I/O) and **composition over inheritance** (no hierarchy deeper than two).

## 2. OWASP Top 10 - the check for each

| Risk | The control we implement | Where it is verified |
|---|---|---|
| Broken access control | Server-side authorisation per resource, deny by default | Integration test per role |
| Cryptographic failures | TLS everywhere, hashed secrets, no PII in logs | Config review + log scan |
| Injection | Parameterised queries, output encoding, no shell from strings | Unit tests with hostile input |
| Insecure design | Threat model per feature, abuse cases written | Design gate |
| Security misconfiguration | No default credentials, debug off in prod, least-privilege roles | Deploy checklist |
| Vulnerable components | Pinned versions, lockfile, `audit`/`pip-audit` in CI | Security gate |
| Auth failures | MFA for admin, session rotation, rate limit on login | Integration test |
| Integrity failures | Signed artefacts, verified webhooks | Deploy checklist |
| Logging failures | Structured logs, no secrets, alert on auth failures | Log review |
| SSRF | Allowlist outbound hosts, no user-supplied URLs fetched server-side | Unit test |

## 3. Accessibility - WCAG 2.2 AA

- Keyboard: every action reachable and operable without a mouse; focus visible; no focus trap.
- Contrast: 4.5:1 for body text, 3:1 for large text and UI borders.
- Semantics: real landmarks, one `h1`, labelled form controls, `alt` on meaningful images.
- States: errors announced, not colour-only; loading and empty states announced.
- Motion: respect `prefers-reduced-motion`; nothing flashes more than 3 times a second.
- Target size: 24x24 CSS px minimum.

## 4. Automated tests

- Unit for logic and edges, integration for the seams, one end-to-end per critical journey.
- Every bug fix carries its reproducing test.
- Deterministic: no wall-clock, network or random in unit tests.
- Suite runtime budget: unit under 10 s, full CI under 5 min. A slow suite gets skipped.

## 5. Lint and typecheck

- One formatter, one linter, configured in the repo, run by CI and by `scripts/gate.sh`.
- Typecheck in strict mode. No `any`/`Any` at module boundaries.
- Zero warnings in CI. A tolerated warning is a permanent warning.

## 6. Security checks

- Secret scan on every push (e.g. `gitleaks`); a hit fails the build.
- Dependency audit fails on high and critical.
- No debug endpoint, stack trace or verbose error in production responses.
- Every new route states its authorisation rule in the PR.

## 7. The gate matrix

| Gate | Command | Pass condition | Blocks |
|---|---|---|---|
| Format | `format --check` | no diff | merge |
| Lint | `lint` | zero errors, zero warnings | merge |
| Typecheck | `typecheck` | zero errors | merge |
| Unit | `test:unit` | all pass, < 10 s | merge |
| Integration | `test:integration` | all pass | merge |
| Secret scan | `gitleaks detect` | no findings | merge |
| Dependency audit | `audit --audit-level=high` | no high or critical | merge |
| Build | `build` | exits 0 | deploy |
| Smoke | `smoke` | all green | keep the deploy |
| Accessibility | manual + axe | no serious findings | merge if UI changed |

`scripts/gate.sh` runs every local gate in one command. CI runs the same set; a gate that exists
only in CI is a gate developers cannot run, so they will not.

## 8. How to change a gate

Loosening a gate requires an ADR in `DECISIONS.md` naming what is now unverified and what
compensates for it. A gate lowered in a PR without an ADR is a defect.
