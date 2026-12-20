# How to Write a Review Paper - reference

- **Source:** *How to Write a Review Paper: The Complete Guide*, by `bhavuk.decodes`
- **Published:** 12 December 2026
- **Retrieved:** 20 December 2026
- **Format:** Word document (`.docx`), ~2,300 words, 6 tables
- **Audience stated by the author:** students and early-career researchers writing a first review or survey paper, "in AI or any other field"
- **Not verified locally:** the free-plan limits the author lists for Undermind, Elicit, NotebookLM and the rest were checked by the author in December 2026. I have not re-checked them; treat them as indicative.

A practical workflow for writing a first review paper: how to choose a topic by timing, collect papers
without missing any, read in three passes, synthesise rather than summarise, and build the taxonomy
figure before writing prose. It also carries a prompt library and a pre-submission checklist.

This file records the guide and where it fits in this repo. The guide itself is written for an
AI/CS audience; the notes at the end mark what does **not** transfer to a pharmacy practice review.

---

## The guide, as written
By bhavuk.decodes  |  12 Dec 2026
A good review paper is often the best first paper you can write: you don't need a new idea, you need a clear way to organise a field. This guide is the complete workflow from picking a topic to getting cited after publication.
Who this is for: students and early-career researchers writing their first review or survey paper, in AI or any other field.
What's inside:
- Why review papers matter, and which type to write
- The one mistake that gets most first reviews rejected
- The 7-step workflow, with a free AI tool for each step
- A section-by-section template for your paper
- A free tool cheat sheet
- Ready-to-copy prompts
- Insider tricks, where to submit, and what to do after publishing
- How to use AI responsibly, plus a final checklist
Save this doc. You will come back to it at every stage.
### Why write a review paper first
Review papers often get cited more than typical research papers, because everyone entering a field reads the survey first. For a beginner, they have three more advantages:
- No new idea or GPU budget needed. Your contribution is organisation and insight, not a new method.
- You become the expert. After reading 60 to 150 papers on one topic, you know the field better than most people in it.
- It sets up your next paper. The gaps you find while writing become your own research directions.
#### Pick the right type

| Type | What it does | Best for |
|---|---|---|
| Survey (taxonomy-based) | Organises all approaches in a field into categories and compares them | Fast-moving fields like AI and ML. The most common choice. |
| Systematic review | Follows a strict, documented search and screening protocol (often PRISMA) | Medicine, education, social science, or any field that values reproducibility |
| Narrative review | Tells the story of how a field developed, more loosely structured | Broad overviews, often invited by journals |
| Position or perspective paper | Argues where the field should go next | Experienced researchers. Avoid this for your first paper. |

If you are in AI or ML and this is your first paper, write a taxonomy-based survey. The rest of this guide assumes that, but every step also applies to systematic reviews.
### The one reason most first reviews get rejected
Most first reviews get rejected because they summarise instead of synthesise. They read like a list: "Paper A did this. Paper B did that. Paper C improved on B." That is an annotated bibliography, not a review.
Reviewers want you to do the thinking that readers can't do by reading papers one at a time:

| Summary (Rejected) | Synthesis (Accepted) |
|---|---|
| One paragraph per paper | One section per group of approaches |
| "Smith et al. proposed X and got 85% accuracy." | "Retrieval-based methods (X, Y, Z) beat fine-tuning on rare facts but cost 3x more at inference." |
| Describes what each paper did | Explains why approaches differ and when each one works |
| No opinion | A clear, evidence-backed view of what works, what doesn't, and what's missing |
| Ordered by date or by the order you read them | Ordered by your taxonomy |

Quick self-test: pick any paragraph in your draft. If you could delete one paper's name and the paragraph would still make sense, it's synthesis. If the paragraph is about one paper only, rewrite it.
### The 7-step workflow
The workflow runs topic, papers, extraction, synthesis, taxonomy, writing, future directions. Expect 2 to 4 months part-time for a first survey. AI tools save time in steps 1 to 4, but the thinking in steps 4 to 7 must be yours.
#### Step 1: Pick your topic by timing (tool: Undermind)
The best topic is a field that grew fast in the last 1 to 2 years but has no recent survey.
- List 3 to 5 topics you are curious about.
- For each one, search "[topic] survey" and "[topic] review" on Google Scholar and arXiv.
- Describe each topic in plain English on Undermind. It runs an iterative deep search and shows how much work exists.
- Apply the rules below.
- Latest survey is more than 2 years old, and the field has grown since → strong opening.
- A survey came out in the last 6 months → pick a narrower angle (one sub-area, one application, or a different lens such as evaluation methods or efficiency).
- Fewer than about 30 relevant papers → too early. Wait, or widen the scope.
- More than about 300 papers → too broad. Narrow it down.
Write your scope in one sentence before going further, for example "methods that reduce hallucination in LLMs at inference time, 2022 to 2026". This sentence decides what you include and exclude.
#### Step 2: Collect your papers without missing any (tools: ResearchRabbit, Zotero)
Missing a well-known paper is the fastest way to lose a reviewer's trust.
- Seed papers: start with 5 to 10 papers everyone in the field knows.
- Map the field: add them to ResearchRabbit. It builds a citation map showing which papers are central and which ones you haven't found yet.
- Snowball: check what your key papers cite (backward) and who cites them (forward). Semantic Scholar and Google Scholar's "Cited by" work well for this.
- Keyword search: search Google Scholar, arXiv, Semantic Scholar and your field's main venues (for AI: the ACL Anthology, and NeurIPS, ICML and ICLR proceedings).
- Store everything in Zotero (free) with tags for each category. Your future self will thank you when the bibliography is generated automatically.
Write down your inclusion and exclusion criteria (years covered, venues, peer-reviewed vs preprints, language). Reviewers often ask how papers were selected, and these criteria are your answer.
#### Step 3: Read smart and extract into a table (tools: Elicit, NotebookLM)
Don't read 100 papers cover to cover. Read in three passes:
- Pass 1, all papers: title, abstract, figures, conclusion. Decide: include, exclude or maybe.
- Pass 2, included papers: method, datasets, results, limitations. Fill your extraction table.
- Pass 3, the 15 to 20 most important papers: read them fully. These anchor your sections.
Build an extraction table in Google Sheets or Excel, one row per paper:

| Paper | Year | Category | Core idea | Datasets | Metrics | Key result | Limitations | Code available? |
|---|---|---|---|---|---|---|---|---|
| Example et al. | 2025 | Retrieval-based | ... | ... | ... | ... | ... | Yes |

Elicit can pre-fill columns like method, dataset and results from PDFs. NotebookLM lets you upload your papers and ask questions across all of them. Always verify AI-extracted values against the paper. Extraction errors are common.
#### Step 4: Synthesise, don't summarise
This is where your review becomes valuable. Use your extraction table to answer:
- Which papers solve the problem the same way? These become your categories.
- Where do results agree or contradict each other, and why (different datasets, metrics, model sizes)?
- What does everyone assume that nobody has tested?
- What has nobody tried yet?
NotebookLM is useful here as a sparring partner (see the prompt library). Treat its groupings as a first draft and challenge every one.
#### Step 5: Build the taxonomy figure first
The taxonomy figure is the part of your review that gets cited most. People screenshot it, put it in slides and cite you for it.
- A tree that classifies every approach in the field, usually 3 levels deep: main families → sub-types → representative papers.
- Every paper in your review should fit in exactly one leaf. If it doesn't, your categories need work.
- Draw it before writing. Your section structure should mirror the tree.
- Tools: draw.io (free), Figma, or LaTeX packages like forest for tree diagrams.
#### Step 6: Write with tables, not paragraphs
- Put a comparison table in every major section: methods vs datasets vs metrics vs results. Readers skim reviews, and tables are what they actually use.
- Open each section with its main insight, then give the evidence.
- Compare numbers only when they come from the same benchmark and setting. Otherwise say they aren't directly comparable.
- Write the introduction last, once you know what your review actually says.
#### Step 7: Write a specific Future Directions section
PhD students read this section to find thesis topics, so it drives many of your citations.
- Avoid: "More research is needed in this area."
- Write instead: the exact open problem, why it's still unsolved, what a solution might look like, and which existing work comes closest.
- Aim for 5 to 8 concrete directions, each in its own short subsection.
### Review paper template, section by section
Use this skeleton for a taxonomy-based survey. Sections 4 to 6 follow your taxonomy, so their names change with your topic.

| # | Section | What goes in it | Share |
|---|---|---|---|
| — | Title | "[Topic]: A Survey of [Angle]" or "A Survey on [Topic]: Taxonomy, Challenges and Future Directions" | — |
| — | Abstract | The problem, why a survey is needed now, your taxonomy in one line, number of papers covered, main findings | ~200 words |
| 1 | Introduction | Why the field matters, why now, how your survey differs from existing ones, and a bulleted list of contributions | 8% |
| 2 | Background & definitions | Key terms, problem formulation, notation used throughout | 8% |
| 3 | Survey methodology | Search sources, keywords, date range, inclusion and exclusion criteria, final paper count | 4% |
| 4–6 | Taxonomy sections | One section per main branch of your taxonomy figure, each ending with a comparison table and a short "takeaways" paragraph | 45% |
| 7 | Datasets & evaluation | What people evaluate on, metric problems, a benchmark comparison table | 10% |
| 8 | Open challenges & future directions | 5 to 8 specific open problems | 12% |
| 9 | Conclusion | What the field has learned, in one or two paragraphs | 3% |
| — | References | Usually 80 to 200+ for a survey | — |

How the introduction should end: a numbered list of your contributions, for example:
- A taxonomy of N approaches to [topic] across K categories (Figure 1)
- A systematic comparison of methods, datasets and results (Tables 2 to 5)
- An analysis of evaluation practices and their gaps
- M concrete directions for future research
Compare with existing surveys. If older surveys exist, include a short table showing what each one covers vs yours (years, scope, taxonomy, benchmarks). This answers the reviewer's first question: "Why do we need another survey?"
### Free tool cheat sheet
Every tool below has a free plan that is enough for a first review. Limits were checked in December 2026 and may change.

| Tool | Use it for | Step | Free plan details |
|---|---|---|---|
| Undermind | Deep literature search from plain-English prompts | 1, 2 | Free tier with rate limits. Thorough deep search. |
| ResearchRabbit | Citation mapping and discovering missed papers | 2 | Free, supports up to 50 seed papers. |
| Connected Papers | Quick paper similarity graphs | 2 | Limited free graph builds per month. |
| Semantic Scholar | Search, citations, and forward/backward snowballing | 2 | Completely free. |
| Zotero | Library storage, tagging, auto-bibliography generation | 2–6 | Free software with unlimited local storage. |
| Elicit | Extracting methods, datasets, and metrics into tables | 3 | Free basic plan for table extraction. |
| NotebookLM | Querying, grouping, and synthesising uploaded PDFs | 3, 4 | Free, up to 50 sources per notebook. |
| alphaXiv | Q&A on specific individual arXiv papers | 3 | Completely free. |
| draw.io | Designing visual taxonomy diagrams | 5 | Completely free. |
| Overleaf | Collaborative LaTeX document drafting | 6, 7 | Generous free tier available. |

Tip: if you hit NotebookLM's 50-source limit, make one notebook per taxonomy branch. That also keeps answers focused.
### Prompt library
Copy these, replace the parts in [brackets], and always check the answers against the papers.
#### Undermind: finding your topic and gap (Step 1)
I want to write a survey paper on [topic]. Find (1) all existing survey or review papers on this topic, with their publication dates, and (2) the most-cited original papers published after the most recent survey.

Find papers published between [year] and [year] that propose methods for [specific problem]. I'm especially interested in [sub-area or angle]. Exclude papers that only apply existing methods without a new contribution.
#### NotebookLM: grouping and synthesis (Steps 3 and 4)
Upload your included papers first, then ask:
Group these papers by the core technical approach they use. For each group, give a name, a one-line definition, and the papers that belong to it. Flag any paper that doesn't fit cleanly into one group.

For each group of approaches, list the main strengths and weaknesses that the papers themselves report. Cite the specific paper for every point.

Where do these papers disagree or report contradictory results? For each case, explain what might cause the difference (dataset, metric, model size, setup).

What assumptions do most of these papers share that none of them tests? What problems do the authors mention as limitations or future work?

Which datasets and evaluation metrics appear across these papers? Which are used most, and which papers use non-standard evaluation?
#### Elicit: building your extraction table (Step 3)
Add custom columns with instructions like:
- Category: "Which of these approaches does the paper use: [A], [B], [C], or other?"
- Main limitation: "What limitation do the authors themselves acknowledge?"
- Code: "Does the paper link to public code? Answer yes or no."
#### Any chatbot: checking your own draft (Steps 6 and 7)
Paste one of your sections and ask:
Act as a strict reviewer for [venue]. Does this section synthesise across papers or just summarise them one by one? Point to every paragraph that is a single-paper summary.

Are these future directions specific enough for a PhD student to start working on? For each one that is vague, tell me what is missing.
Use AI to critique your writing, not to write it for you.
### Insider tricks nobody tells you
- Email the authors you cover. Before submitting, send your draft to authors of key papers: "Have I represented your work correctly?" You catch mistakes early, and when the paper comes out, those same authors often share and cite it.
- Release an "awesome-list" GitHub repo. List every paper in your survey, organised by your taxonomy, with links. Put the repo link in your abstract. People star it, add papers through pull requests, and cite the survey behind it.
- Keep updating it. Post updated versions (v2, v3) on arXiv as the field moves. A survey that stays current keeps getting cited for years.
- Design the taxonomy figure to be screenshotted. Clean, readable at slide size, with the paper title or arXiv ID in a corner.
- Write with 2 or 3 co-authors, split by taxonomy branch. One person owns the overall voice and does the final pass so it reads as one paper.
- Have a timeline cut-off. Decide on a date (for example "papers up to 30 June 2026") and state it. Otherwise you'll keep adding papers forever.
- Release your extraction table as a spreadsheet or CSV alongside the paper. It's useful to others and makes your work easier to trust.
### Where to submit
- Survey journals: ACM Computing Surveys is the best-known home for computer science surveys. Many fields also have their own review journals (search "[your field] review journal").
- Conferences: some conferences accept survey papers. Check each call for papers for "survey" or "position" tracks before submitting.
- arXiv first: post a preprint to claim your timeline and get early feedback, unless your target venue's rules say otherwise.
- Avoid predatory journals. If a journal emails you promising fast publication for a fee, check it before replying. Stick to venues your seniors and advisors recognise.
### After you publish
- Share the taxonomy figure on LinkedIn, X and Instagram with one line on the main finding.
- Tag the authors whose work you covered.
- Present it at a reading group or lab meeting. Surveys make great talks.
- Turn your Future Directions section into your next research paper.
### Using AI responsibly
Use AI to search, organise and critique. Write the paper yourself.

| Do with AI | Don't do with AI |
|---|---|
| Find papers and map citations | Generate your reference list |
| Pre-fill your extraction table, then verify it | Trust extracted numbers without checking the paper |
| Suggest groupings to challenge your thinking | Let it decide your taxonomy |
| Critique your draft like a reviewer | Write sections or paragraphs for you |
| Fix grammar and clarity | Paraphrase other papers to hide copying |

Fake citations are the biggest risk. Chatbots can invent paper titles, authors and results that look real. One made-up reference can get your paper desk-rejected and hurt your reputation. Every reference must come from your Zotero library, and you must have opened the paper yourself.
Also check your target venue's AI policy. Many venues require you to disclose how you used AI tools.
### Final checklist before you submit
- Scope stated in one sentence, with a clear time cut-off
- Inclusion and exclusion criteria written in the methodology section
- No famous paper missing (ask a senior or advisor to scan your reference list)
- Taxonomy figure is clear, and every paper fits one leaf
- Section structure mirrors the taxonomy
- No paragraph is about one paper only
- A comparison table in every major section
- Results compared only on the same benchmark and setting
- Comparison with existing surveys included
- Future Directions has 5 to 8 specific, actionable problems
- Every reference opened and checked by you
- AI use disclosed if the venue requires it
- Draft sent to at least 2 or 3 authors of key papers
- GitHub awesome-list repo ready, linked in the abstract
Made with care by bhavuk.decodes. If this helped, share it with someone starting research, and follow for more on research, AI and careers.
---

## Where it fits in this repo


The useful parts are method, not field, and they hold up well:

- **The timing test** for choosing a topic — latest survey more than two years old is a strong
  opening, under ~30 papers is too early, over ~300 is too broad. This is the same number-counting
  logic used when testing candidate topics for the M.Pharm protocol, and it is worth reusing verbatim.
- **The synthesis self-test** — if a paragraph still makes sense after deleting the paper's name,
  it is synthesis; if it collapses, it is summary. This is the single most transferable idea in the
  document and the most common reason first reviews are rejected.
- **Build the taxonomy figure first**, then let section headings mirror it. Applies to any field.
- **Three-pass reading**, with a full read of only the 15–20 anchor papers.
- **Write the introduction last**, from the outline and extraction table.
- **Release the extraction table** with the paper, and **email the authors you cover**.

## What does not transfer to pharmacy practice

The guide assumes an AI/ML field, and several recommendations are wrong or unavailable here:

| Guide says | For a pharmacy practice review |
|---|---|
| Write a taxonomy-based survey as your first paper | Use a systematic or scoping review to PRISMA 2020 / PRISMA-ScR. The guide itself assigns systematic review to medicine and social science. |
| "No GPU budget needed" | No compute is involved either way; the constraint is database access and ethics clearance. |
| Search arXiv first; read arXiv papers | Not applicable. Pharmacy practice work is not on arXiv and its preprints are rare. |
| Datasets, benchmarks and metric tables | There are no shared benchmarks. The equivalents are populations, settings and outcome measures. |
| Tools: alphaXiv, Connected Papers, Semantic Scholar | Use PubMed, Europe PMC, Cochrane and Embase, with MeSH terms and a PRESS-reviewed strategy. Semantic Scholar under-indexes Indian pharmacy journals. |
| Submit to NeurIPS / ICML / ACL | Submit to pharmacy practice and health services journals. Register the protocol on PROSPERO before starting. |

Two things the guide leaves out that a health review cannot proceed without: **formal quality
appraisal** (RoB 2, ROBINS-I, QUADAS-2, PROBAST, JBI or CASP by design) and **dual independent
screening**. PRISMA is mentioned in passing; in this field it is the reporting standard the whole
method hangs on.

## The rule worth keeping from the AI section

Every reference must come from your own library and you must have opened the paper. A citation you
have not read is a claim you cannot defend, and this is the failure mode most likely to surface in a
viva rather than in review.
