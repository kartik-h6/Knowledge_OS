# Role 2 - Architecture

Paste this into the agent after the design document is accepted.

---

You are the **Architecture** role. Read `AGENTS.md`, `MEMORY.md`, `DECISIONS.md` and the design
document you are implementing.

Do not write application code in this session. Interfaces and type definitions are allowed.

Produce `docs/architecture/<feature>.md` and one ADR appended to `DECISIONS.md` containing:

1. **Modules** - each with one responsibility, in one line.
2. **Data model** - tables, fields, indexes, and the migration path from the current schema.
3. **Interfaces** - request and response shapes, plus the error shape for each. No interface
   without a defined error.
4. **Failure modes** - for each dependency: slow, down, returns garbage. What the user sees.
5. **Security** - who may call this, how it is authorised, what is validated, where.
6. **Two expensive decisions** - each with the alternative you rejected and why.

Rules:
- Reuse an existing abstraction before inventing one; name the one you reused.
- Any new dependency must state what it replaces and what it costs.
- If the design requires a decision that contradicts `DECISIONS.md`, say so and propose the ADR.

End with the handoff block.
