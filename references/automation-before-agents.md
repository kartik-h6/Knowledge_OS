# Automate before you delegate

- **Source:** Janet Perez, "Chasing AI. Ignoring ROI. Not every business problem requires an AI solution." LinkedIn, 4 December 2026
- **Link:** https://www.linkedin.com/posts/janetperez4_chasing-ai-ignoring-roi-not-every-business-activity-7534589575034294273-EEje
- **Retrieved:** 2026-12-19
- **Used for:** the automation-versus-agent decision at the Design gate in
  `scaffolds/project-wednesday/`
- **Also kept at:** `scaffolds/project-wednesday/references/automation-before-agents.md`, so the
  scaffold stays self-contained when it is copied into a project. Update both together.

A decision rule for the first question on any workflow: does this need an agent at all?

---

## The rule

**If a task follows predictable rules, has defined steps and needs a consistent outcome, build
automation. Use an agent only for the part that needs interpretation, context-dependent
judgement, or adaptation to conditions you cannot enumerate.**

Most real systems are both: automation carries the predictable path, an agent handles the
exceptions inside a boundary. The mistake is starting with the agent and hoping the rules fall
out of it.

## Four tests, in order

| Test | Question | If the answer is... |
|---|---|---|
| Process complexity | Is the workflow predictable and rule-based? | Yes → automate it. Do not put a model in the path |
| Business value | Does AI beat what existing technology already does here? | No → automate it, or leave it alone |
| Total cost of ownership | Build + integration + maintenance + monitoring + training + human oversight | Agent only if it still wins after all six |
| Risk and governance | What may it access, decide and execute? Where does a human step in? | Undefined → do not ship it |

## Two corrections to the usual framing

**The comparison is not "cheap rules versus expensive agents".** Automation rots too: it breaks
when an input format shifts, it accumulates undocumented exceptions, and the person who wrote it
leaves. The honest question is *which failure mode can you afford to maintain*. A rule flow that
silently stops matching is worse than an agent that costs more and says "I don't know".

**Both totals hide a human.** The agent's cost includes someone reviewing its output. The
automation's cost includes someone noticing when it breaks — and nobody is assigned that, which
is why these systems fail quietly.

## Two questions that sharpen the maths

- **Should this work exist at all?** Eliminating a step beats automating it. Check this before
  comparing technologies. (From Robert Ashner in the same thread.)
- **Price the agent on the exception, not the whole process.** If automation handles 90%, the
  business case is the remaining 10% — usually a much smaller number than the one that got
  approved. (From Abrar Mahi.)

And one line on governance, worth copying verbatim into any agent design: **an approval only
protects you if it names the exact action.** An approval that says "yes" lets anything through.
(From Olusanya Timothy.)

## The procedure

1. Write the flow as numbered steps, as the Design role already requires.
2. Mark each step **rule** or **judgement**.
3. Every `rule` step becomes automation. Name the tool, not a model.
4. Every `judgement` step becomes the agent's scope — and nothing else.
5. Name the boundary: what the agent may read, decide and do, and which actions need an approval
   that names the action.
6. If no step is marked `judgement`, the answer is no agent. Say so in the design document and
   move on.

## Where this shows up in my own work

- WhatsApp inquiry routing, the client-brief → draft pipeline, and the n8n expense-tracker
  worksheet are rule steps. They should stay deterministic and auditable.
- PMAS is offline-first and deterministic by design; the model sits on interpretation, not on the
  transaction.
- The agentic layer stays thin and sits where interpretation happens. If I cannot name that step,
  the agent is decoration.

## Unverified

- This is one practitioner's argument plus a comment thread, not a study. It matches my own
  experience; treat it as a decision rule, not evidence.
- The four tests are quoted in substance from the post. The two corrections and the procedure are
  mine.
