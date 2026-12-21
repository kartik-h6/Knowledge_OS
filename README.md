# Knowledge OS

> "A personal knowledge system for exploring how healthcare information becomes better understanding, better decisions, better behaviors, and better health outcomes."

This repository is also a self-introduction: `00_ABOUT.md` is the narrative, `profile.json` the structured facts, and `llms.txt` the machine-readable summary. Start there if you want to know who I am before you read how I think.

---

## Why this repository exists

This repository is not a collection of notes.

It is a thinking system.

Its purpose is to transform everyday learning into connected knowledge that can be applied, communicated, tested, and improved.

Everything I learn—through study, research, clinical exposure, conversations, conferences, books, or projects—enters this system before becoming an article, a presentation, a research idea, a product feature, or a LinkedIn post.

The goal is not to remember more.

The goal is to think better.

---

## The gap this works on

Two failures I keep running into in healthcare delivery:

1. **The Capability Gap** — health systems produce enormous volumes of evidence-based material, which arrives as information overload rather than understanding.
2. **The Comprehension Gap** — at the point of care, patients need immediate, simple, and culturally synchronised guidance to stay adherent and manage chronic conditions.

Working hypothesis: technology-assisted, vernacular, visual-first communication can measurably improve adherence and reduce avoidable re-hospitalisation.

---

## Core principle

Information alone rarely changes outcomes.

And the pathway is not automatic:

                CONTEXT
    (language, access, cost, beliefs,
     culture, health literacy, systems)
                     |
                     v
    Information -> Understanding -> Decision -> Action -> Outcome

Context influences every stage.

A person may understand perfectly and still not act because of cost, access, adverse effects, beliefs, fear, family influence, routines, or system barriers.

Everything in this repository explores one part of this pathway.

---

## How knowledge flows

Observe
↓
Capture
↓
Research
↓
Connect
↓
Reflect
↓
Create
↓
Discuss
↓
Improve
↓
Archive

Nothing is collected without purpose.

Nothing is published without reflection.

---

## How to read this repository

If you are new to this system, read in this order:

1. `00_ABOUT.md` — who I am and what I work on.
2. `README.md` — this file. What the system is and how it is organised.
3. `01_KNOWLEDGE_MAP.md` — the questions I am exploring.
4. `03_SECOND_BRAIN_INDEX.md` — the pipeline that turns input into output.
5. `02_EDITORIAL_CONSTITUTION.md` — how I write and what I refuse to publish.
6. `04_ESSAY_INDEX.md` — the essay series, its Books and Seasons.
7. `05_FOUNDER_FRAMEWORK.md` — how I validate and build ventures.

Then:

- `NOW.md` — what I am focused on right now.
- `INBOX.md` — raw capture, before processing.
- `templates/` — the reusable forms every note follows.
- `DECISIONS.md` — why the system is built this way.
- `GLOSSARY.md` — the words this system uses.

---

## Repository structure

```
Knowledge_OS/
├── README.md                        this file
├── 00_ABOUT.md                      who I am — the self-introduction
├── llms.txt                         concise summary for LLM tools
├── profile.json                     structured profile data
├── NOW.md                           current focus
├── INBOX.md                         capture before organizing
├── 01_KNOWLEDGE_MAP.md              the questions I am exploring
├── 02_EDITORIAL_CONSTITUTION.md     how I write
├── 03_SECOND_BRAIN_INDEX.md         how knowledge flows
├── 04_ESSAY_INDEX.md                essay series master index
├── 05_FOUNDER_FRAMEWORK.md          how I validate and build ventures
├── 06_PROFILE_RUNBOOK.md            what to do, when, and in what order
├── DECISIONS.md                     why the system is built this way
├── GLOSSARY.md                      the words this system uses
├── templates/                       reusable templates
│   ├── note-template.md
│   ├── paper-template.md
│   ├── conference-template.md
│   ├── project-template.md
│   ├── essay-template.md
│   └── interview-self-introduction.md
├── editorial_os/                     LinkedIn workflow skills and prompts (tooling)
├── capture/                          raw observations
├── research/                         papers and evidence
├── thinking/                         connected notes and frameworks
├── projects/                         PMAS, TechStudyHubCore, research, prototypes
├── writing/                          drafts
└── published/                        finished public work
```

The numbered files (00–06) are the core system documents. The folders hold the work itself. `editorial_os/` is the exception: it holds tooling, not documents, and it is subordinate to `02_EDITORIAL_CONSTITUTION.md` and `04_ESSAY_INDEX.md`.

---

## Core documents

| File | Purpose | Answers |
|---|---|---|
| `00_ABOUT.md` | Who I am, what I work on, how I think | Who is this? |
| `01_KNOWLEDGE_MAP.md` | The questions I am exploring, and the canonical domain list | What am I studying? |
| `02_EDITORIAL_CONSTITUTION.md` | Writing standards, banned words, evidence rules | How do I write? |
| `03_SECOND_BRAIN_INDEX.md` | The pipeline from input to output | How does knowledge flow? |
| `04_ESSAY_INDEX.md` | The essay series, Books, Seasons, quality test | What am I publishing? |
| `05_FOUNDER_FRAMEWORK.md` | Validation, pricing, build discipline | How do I build? |
| `06_PROFILE_RUNBOOK.md` | Trigger, reason, inputs and done-condition for each routine job | What do I do next, and when? |

---

## Status legend

Notes and projects carry a status, so nothing is ever mistaken for more than it is:

- **[FACT]** — actually built, used, tested, or decided.
- **[EXPERIMENT]** — explored, not necessarily completed.
- **[LESSON]** — learned from the experience.
- **[FUTURE IDEA]** — considered, not implemented.

Future ideas are never presented as completed work.

---

## Vocabulary

One system. One set of words.

- Publication: Healthcare Knowledge Essays
- Book: major intellectual territory
- Season: smaller arc inside a Book
- Essay #: permanent chronological number. Numbers never change after publication.
- "Chapter": not used.

The essay master index lives in 04_ESSAY_INDEX.md.

---

## Folders and domains

Folders describe workflow stage (where a note is in its life).

Domains (defined in 01_KNOWLEDGE_MAP.md) describe topic (what the note is about).

The domains in 01_KNOWLEDGE_MAP.md are the single canonical list. Every other document refers to them; none redefines them.

A note lives in one folder and carries one or more domain tags.

---

## The founder framework

05_FOUNDER_FRAMEWORK.md is the operating system for the building side of this work.

The healthcare essays investigate a problem. The founder framework governs how that investigation turns into ventures—how ideas are validated, how value is delivered, and how a business is built around a validated problem rather than a hope. It is the discipline behind projects such as PMAS and TechStudyHubCore.

It connects to the rest of the repository through the Building in Public domain and the projects/ folder: an essay question can become an experiment, an experiment can become a project, and a project is built using this framework.

Two bodies of work, one method: understand the problem, validate with evidence, and build only what is proven useful.

---

## Related work

The knowledge system is the thinking layer. These are the built layers:

| Repository | What it is |
|---|---|
| [PMAS](https://github.com/kartik-h6/PMAS) | Pharmacist-led medication and adherence support — an offline-first, multilingual telepharmacy platform. The applied side of the understanding → action problem. |
| [e-library](https://github.com/kartik-h6/e-library) | A semester-wise B.Pharm study library (PCI 2026 / NEP 2020). The education domain, built. |
| [digital-setup](https://github.com/kartik-h6/digital-setup) | TECHSTUDYHUBCORE's bilingual digital-services platform for local businesses. |
| [Portfolio](https://github.com/kartik-h6/Portfolio) | The professional identity layer. |
| [techstudyhubcore-archive](https://github.com/kartik-h6/techstudyhubcore-archive) | The honest record of the TechStudyHubCore journey — what was built, learned, and retired. |

Nothing here exists in isolation. An idea can move from a note in this repository into any of these, and back.

---

## For machines

- `llms.txt` — a concise, link-first summary for LLM tools.
- `profile.json` — the profile as structured, parseable data.
- `00_ABOUT.md` — the narrative equivalent of both.

---

## Working principles

- Curiosity before certainty.
- Evidence before opinion.
- Systems before symptoms.
- Questions before conclusions.
- Learning before publishing.
- Progress before perfection.

---

## Success

This repository is successful if it helps me:

- ask better questions,
- connect ideas across disciplines,
- improve my reasoning,
- create useful knowledge,
- and document how my thinking evolves over time.

If those happen consistently, publications, presentations, products, and opportunities become natural outcomes—not the primary goal.

---

## Versioning

This is a living repository.

Git history is the changelog.

Manual version numbers are not maintained.
