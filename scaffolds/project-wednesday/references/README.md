# references/ - Verified documentation and technical specs

External knowledge, copied into the repo, so an agent cites a real spec instead of remembering
one. A reference that is not dated and versioned is a rumour.

## What goes here

- Vendor API contracts we depend on (rate limits, error codes, pagination).
- Standards we implement (WCAG 2.2, OWASP ASVS, the relevant RFC).
- Benchmarks and spike results that a decision rests on.
- Screenshots of a UI we must match.

## What does not

- Secrets, tokens, customer data, or anything from a private account.
- Whole vendor documentation sites. Excerpt the part we rely on.
- Anything unverified. Mark it `DRAFT - unverified` if it must live here.

## Naming

```
<topic>-<source>-<version>.md
```

Examples: `stripe-webhooks-v2026-03.md`, `wcag-2.2-aa-checklist.md`, `rag-benchmark-2026-11.md`.

## Header every reference carries

```markdown
# <Title>

- **Source:** <official URL>
- **Version:** <version or API date>
- **Retrieved:** YYYY-MM-DD
- **Verified by:** <who checked it against the source>
- **Used for:** <the decision or module that depends on it>
```

## Rule for agents

If a claim about an external system matters to the code, it must trace to a file in this folder.
No file, no claim: write "unverified" and ask.
