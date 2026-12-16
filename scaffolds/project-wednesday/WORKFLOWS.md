# WORKFLOWS.md - Development, testing, debugging and deployment pipelines

How work moves from an idea to production without skipping a step under time pressure.

---

## 1. Development loop

```
read MEMORY.md -> pick one task -> plan (files, tests) -> write the failing test
   -> write the code -> run ./scripts/gate.sh -> commit -> PR -> review -> merge
```

Rules for the loop:

- **One task per branch.** Branch name: `feat/short-name`, `fix/short-name`, `chore/short-name`.
- **Test first where the behaviour is testable.** A test written after the code proves the code
  does what it does, not what was asked.
- **Commit when the gates pass**, not when the code is complete. Small green commits beat one
  large hopeful one.
- **Never leave the branch broken at the end of a session.** If you must, say so in
  `DECISIONS.md`'s iteration log and mark the PR draft.

## 2. Testing pipeline

| Layer | What it proves | Runs on | Budget |
|---|---|---|---|
| Unit | A function's logic, including edges | every commit | < 10 s |
| Integration | Modules together, real database or a faithful stand-in | every push | < 2 min |
| End-to-end | The user's journey through the real UI | PR + before deploy | < 10 min |
| Contract | Our API still matches what clients expect | PR | < 1 min |
| Smoke | Production is alive after deploy | after deploy | < 1 min |

Rules:

- A failing test blocks merge. No `--force`, no `skip`, no "it was flaky" without an issue.
- Coverage is a smoke detector, not a target. Cover the risky paths; do not chase 100%.
- Every bug fix starts with a test that reproduces it.
- Test data is generated, never copied from production.

## 3. Debugging protocol

Work in this order. Do not skip to step 4.

1. **Reproduce.** Exact input, exact environment, exact steps. A bug you cannot reproduce is a
   bug you will "fix" twice.
2. **Localise.** Which layer? Bisect commits, add one log at the boundary, or write a failing
   test at the suspected layer.
3. **Explain.** State the cause in one sentence before changing code. If you cannot, you are
   still guessing.
4. **Fix the cause**, and every other place the same cause exists - search for the cause, not
   the error text.
5. **Prove it.** The failing test now passes; the full suite still passes.
6. **Record.** If the cause was a wrong assumption, add a line to `MEMORY.md` so nobody makes
   it again.

After two failed fixes for the same problem, stop and write down what you know: what you tried,
what happened, what you need. Another guess costs more than a question.

## 4. Review checklist

Reviewer confirms, in the PR:

- [ ] The change does what the description says, and nothing else.
- [ ] A test fails without it and passes with it.
- [ ] Gates green: lint, typecheck, unit, integration, security.
- [ ] No secret, no debug output, no dead code.
- [ ] Errors are handled, not swallowed.
- [ ] External input validated; authorisation checked on the server.
- [ ] Accessibility and the 360 px layout checked if the UI changed.
- [ ] `MEMORY.md` / `DECISIONS.md` updated if a fact or choice changed.

## 5. Deployment pipeline

```
merge to main -> CI gates -> build artefact -> deploy to staging -> smoke test
   -> manual approval -> deploy to production -> smoke test -> monitor 30 min
```

Rules:

- **Build once, promote the same artefact.** Never rebuild for production.
- **Migrations run before the code that needs them**, and must be backward compatible for one
  release so a rollback is safe.
- **Every deploy is reversible.** Know the rollback command before you press deploy.
- **Feature flags for anything risky.** Ship dark, enable for 1%, then all.
- **Deploy when someone is watching.** Not at the end of the day, not on a Friday, not alone.
- **Record the deploy** in the iteration log: version, time, who, what changed.

## 6. Rollback and hotfix

- **Rollback first, diagnose second.** If production is broken, restore the last good artefact,
  then find the cause on a branch.
- A hotfix is a normal fix on a branch off the deployed tag, with a test, reviewed and merged
  back into `main` the same day. It does not skip the gate; it uses a smaller one: unit + smoke.
- After any incident: a short written note in `DECISIONS.md` - what broke, the blast radius, the
  cause, the fix, and the one change that prevents a repeat.

## 7. Release checklist

- [ ] Version bumped in one place.
- [ ] `MEMORY.md` current.
- [ ] `DECISIONS.md` has an entry for every choice this release locked in.
- [ ] Migrations tested on a copy of production data.
- [ ] Rollback rehearsed or at least written down.
- [ ] Monitoring and alerts in place for the new paths.
- [ ] Changelog entry in plain language for users.
