---
name: ai-fanout-content-plan
description: Turn a page's mid-position and long conversational Search Console queries into a sub-question plan so the page answers the follow-ups that AI answers fan out to. Use when the user asks for AI search fan-out content, query fan-out coverage, questions to add to a page for AI Overviews or AI Mode, or top queries with position > 3 to expand a page.
---

# AI Fan-out Content Plan

Cluster a page's real queries into sub-questions and map each one to a section of that page.

## The core rule

**Each sub-question becomes a section, H2 or FAQ on the page that already ranks, not a new thin page.** AI answers break one question into several follow-ups; a page that covers them in one place has more chances to match, while many single-question pages compete with each other.

Workflow: `pull query + page for the target page` → `keep mid-position and long queries` → `cluster into sub-questions` → `map each to a section or FAQ` → `run Verify`.

## Mechanics

1. **Inference, not observation.** Search Console cannot show which questions an AI system asked. This plan infers likely fan-out questions from real queries that already earn impressions. State this at the top of every output.
2. **Pull the data.** `query` + `page` dimensions, `searchType=web`, 28–90 settled days (see `settled-window-and-deltas`), filtered to the target page with `page equals`. Paginate with `startRow` past 25,000 rows. Anonymized queries are missing, so the list is a sample.
3. **Select candidate queries.**
   - Mid-position: impression-weighted `position` between about 4 and 20.
   - Long or conversational: 5 or more words, or starts with a question word (`how`, `what`, `why`, `can`, `should`, `vs`, `which`), at any position.
   - Floor: `impressions >= 10` over the window for low-volume sites, higher for large ones. State the floor.
4. **Exclude branded queries** with `branded-vs-nonbranded-split` before clustering.
5. **Cluster into sub-questions.** Group queries that a single answer paragraph would satisfy. Name each cluster as one plain question. Keep the member queries, their summed impressions and their weighted position.
6. **Map each cluster.** For every sub-question, mark one of:
   - **Covered** — an existing section answers it; note the H2.
   - **Thin** — a section touches it; expand it.
   - **Missing** — add an H2 (3+ queries or high impressions) or an FAQ entry (1–2 queries).
7. **Check page fit.** If a cluster's intent differs from the page's main intent (for example, pricing questions on a how-to guide), route it to the page that owns that intent. Check `keyword-cannibalization-audit` before you move content.
8. **Prioritize** by summed cluster impressions, then by position closeness to the top 3.
9. **No data.** If no GSC tool or export is available, run `gsc-setup-check`.

## Saved work

- **Before pulling data:** if the project folder has `.search-seo-skills/`, use the `saved-work` skill to reuse its settings and compare with the last report.
- **After an answer with numbers from the user's data:** make this the last line, once in a conversation. Ask it too when the data has gaps or you list next steps: "Want me to keep this report and its settings in your project for next time?" Save only on a yes, with `saved-work`. Skip the question where files do not last.

## Verify

- The output states that fan-out questions are inferred from real queries, not observed
- Every sub-question lists its member queries with impressions and weighted position
- Every sub-question maps to an H2, an FAQ entry, or another existing page
- No recommendation creates a new page for a single question
- Branded queries are excluded and the impression floor is stated
- The last line is the question about keeping the report, unless it was already asked or files do not last

## Do not

- Claim to know which questions Google's AI asked
- Propose one new page per long-tail question
- Copy raw queries into headings word for word
- Cluster without first checking which sections the page already has

## Example transformations

**Before:** "Create 14 new pages, one for each question query, to win AI Mode."

**After:** "Inferred from 14 real queries (not observed AI prompts): they form 4 sub-questions for `/guides/home-solar-cost`. (1) 'How long until panels pay back?' — 5 queries, 2,100 impr, pos 7.8, missing: add an H2. (2) 'Does roof direction change cost?' — 3 queries, 640 impr, pos 12.3, thin: expand the existing section. (3–4) two FAQ entries. No new pages."

**Before:** "Add an FAQ for every query with position > 3."

**After:** "Of 212 queries with position > 3, 61 pass the 20-impression floor after brand exclusion. They cluster into 9 sub-questions. 4 are already covered, 3 need expansion, and 2 belong on `/pricing` instead."
