# Business starter kit — six-phase prompt set

A sequential prompt list for taking a business from an unnamed idea to a 90-day growth plan. Received as a Claude-specific document; the model name is removed here and a carry-forward block added, so the phases work across any assistant.

---

## What changed from the original

| Original | Now | Why |
|---|---|---|
| "Hey Claude, I am starting a new business" | No model named; the prompt opens with the task | Naming a model in the prompt ties the document to one vendor and does nothing for the output |
| Title: "Claude Business Starter Kit" | "Business starter kit" | Same reason; the method is model-agnostic |
| Each phase assumed one continuous conversation | A carry-forward block after each phase | Switching assistants between phases breaks the chain, because Phase 2 refers to "the niche and customer research from Phase 1" |
| No place for the business idea | One fillable line at the top of Phase 1 | Makes it reusable across ventures instead of a one-off |
| "Make no mistakes" | "State your assumptions and flag anything you could not verify" | The original asks for something no model can deliver; the replacement asks for something it can |

Everything else is as received — the six phases, the numbered items and the closing instruction on each phase.

---

## How to use it across different assistants

The phases depend on each other: Phase 2 needs Phase 1's niche and customer work, Phase 3 needs the offer, and so on. In a single conversation that context is automatic. Across different assistants it is not, so run this after every phase:

> Summarise this phase as a compact brief under 300 words, under these headings: niche, ideal customer, offer, price, channels, key assumptions, open questions. Write it so it can be pasted into a fresh conversation with no other context.

Save that brief. When you start the next phase — in this assistant or another — paste it above the phase prompt, prefixed with `Context from the previous phase:`.

---

## The prompts

### Phase 1 — Foundation and validation

> I am starting a new business. My idea, if I have one, is: [one line, or "not decided yet"].
>
> Help me with the foundation:
>
> 1. Find a profitable niche
> 2. Research my competition
> 3. Identify ideal customers (create detailed customer personas)
> 4. Find potential customers and where they hang out
>
> Be specific, practical and realistic. State your assumptions and flag anything you could not verify.

### Phase 2 — Offer and pricing

> Based on the niche and customer research below, help me:
>
> 1. Create a strong offer
> 2. Set the right pricing strategy
> 3. Write a clear value proposition
> 4. Design the core product or service package
>
> Make it concrete enough to sell, and say what evidence would confirm the price is right.
>
> Context from the previous phase: [paste the Phase 1 brief]

### Phase 3 — Acquisition system

> Help me build the customer acquisition system:
>
> 1. Generate leads (list methods and channels)
> 2. Write cold outreach sequences (email and LinkedIn)
> 3. Personalise outreach messages
> 4. Create a sales proposal template
> 5. Write a sales call script
> 6. Handle common customer objections
>
> Make the language natural and specific to this customer. Do not exaggerate what the offer does.
>
> Context from the previous phase: [paste the Phase 2 brief]

### Phase 4 — Website and funnel

> Help me build the digital presence:
>
> 1. Build a website structure (pages and copy outline)
> 2. Create a high-converting landing page
> 3. Describe ad creative concepts
> 4. Create marketing content ideas
> 5. Build a complete sales funnel
>
> Focus on clarity and simplicity. For each claim on the landing page, name the proof it needs.
>
> Context from the previous phase: [paste the Phase 3 brief]

### Phase 5 — Systems and automation

> Help me set up operations:
>
> 1. Set up CRM automation
> 2. Create follow-up sequences
> 3. Build a customer onboarding system
> 4. Create case study templates
> 5. Automate repetitive tasks
> 6. Track business performance (key metrics and tools)
>
> Keep the systems simple and scalable. Prefer what one person can run.
>
> Context from the previous phase: [paste the Phase 4 brief]

### Phase 6 — Growth and retention

> Finally, help me grow and retain customers:
>
> 1. Improve conversion rate (specific tactics)
> 2. Retain existing customers
> 3. Create a simple growth plan for the next 90 days
>
> Be practical and prioritise the few actions with the largest effect.
>
> Context from the previous phase: [paste the Phase 5 brief]

---

## Notes

**What it gets right.** The sequence is correct, and that is most of the value. Niche, then offer, then acquisition, then funnel, then systems, then growth is the real dependency order; most prompt collections dump all of it in one message and get a generic answer. Each phase carries a tone instruction, which measurably changes the register of the output. And Phase 2 explicitly refers back to Phase 1, which is what forces the assistant to build on prior work instead of starting over.

**Where it is weak.** Three things worth knowing before relying on it.

*"Make no mistakes" does nothing.* No model can guarantee accuracy, and instructions of this kind tend to produce hedging rather than care. The replacement in this version asks for assumptions and flags, which is something the model can actually comply with.

*Nothing in it asks for evidence.* Phase 1 asks for competitor research and for where customers gather, and a model will produce confident, plausible, unverifiable specifics — named communities, rough market sizes, assumed willingness to pay. Every one of those needs checking against a real source before money is spent on it. The framework in `05_FOUNDER_FRAMEWORK.md` already says evidence over opinions and that payment commitments beat compliments; this kit is weaker than the framework it would sit beside.

*"Conversion-focused" pulls against the integrity principle.* The original closes Phase 2 with "make it compelling and conversion-focused". Principle 8 of the founder framework is integrity over manipulation — understanding what customers want without exploiting fear or selling outcomes you cannot support. Keep the conversion framing for layout and clarity, not for claims.

One smaller point: Phase 4 asks the assistant to "design ad creatives". A text model can describe concepts and write copy; it cannot produce the artwork. Read that step as a brief for a designer.
