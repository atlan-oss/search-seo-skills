---
name: title-meta-rewrite
description: Rewrite title tags and meta descriptions across many pages from each page's Google Search Console query census, and measure the change with settled windows. Use when the user asks to rewrite titles at scale, bulk-optimize meta descriptions, fix low-CTR titles across a section, or measure whether a title change worked.
---

# Title and Meta Rewrite

Rewrite titles and meta descriptions in batches from real query data, protect what already earns clicks, and measure the result.

## The core rule

**Every new title must keep the terms behind at least 80% of the page's current clicks, and every batch ships with a saved baseline and a control group.** A title written for one new keyword can delete the words that earn most of the page's clicks, and without a baseline nobody can tell.

Workflow: `select pages` → `pull query census per page` → `extract protected terms` → `draft title and meta` → `save baseline and control group` → `ship and measure` → `run Verify`.

## Mechanics

1. **Get data first.** If no Search Console tool or export is available, run `gsc-setup-check`.
2. **Select pages.** Use pages with at least 1,000 impressions in the last 90 settled days and position 1–10 (CTR is the lever there). Rank by `impressions × (expected CTR − actual CTR)` from `striking-distance-and-ctr-bleed`. Batch at most 50 pages per release.
3. **Query census per page.** Pull `["page","query"]` over 90 settled days, `rowLimit` 25,000 with `startRow` pagination. For the single-page method (80% click set, H1 and FAQ routing), follow `page-copy-and-h1-alignment`; this skill applies the same rule to many pages.
4. **Protected terms.** Per page, list the queries that make up 80% of clicks and extract their shared words and modifiers (for example: `free`, `template`, `2026`, `vs`, a product name). Each protected term must appear in the new title, or the draft is rejected.
5. **Draft the title.** Lead with the protected head term. Add one differentiator taken from high-impression, low-CTR queries (price, format, audience, year). Keep the brand at the end. Length guide only: about 50–60 characters, or roughly 600 px on desktop; Google truncates by pixel width, so treat both as guidance.
6. **Draft the meta description.** Answer the main query intent in the first sentence and name one concrete detail (count, price, format). Length guide only: about 120–160 characters. Meta descriptions are not a ranking factor; they affect CTR only when Google uses them.
7. **Expect rewrites.** Google may rewrite titles and often builds snippets from page text. Make the H1 and the first paragraph agree with the new title, which makes Google more likely to keep it.
8. **Save the baseline.** Before release `T0`, store per page and per protected query: clicks, impressions, CTR, position for the 28 settled days ending `T0−1`.
9. **Control group.** Hold back 10–20% of eligible pages with similar impressions and position. Do not change them.
10. **Measure.** Compare `[T0+3 .. T0+30]` with `[T0−28 .. T0−1]` once settled (`settled-window-and-deltas`). Success = treated pages' CTR change minus control pages' CTR change, at similar position. Flag any page whose protected queries lost more than 20% of clicks, and revert it.

## Saved work

- **Before pulling data:** if the project folder has `.search-seo-skills/`, use the `saved-work` skill to reuse its settings and compare with the last report.
- **After an answer with numbers from the user's data:** make this the last line, once in a conversation. Ask it too when the data has gaps or you list next steps: "Want me to keep this report and its settings in your project for next time?" Save only on a yes, with `saved-work`. Skip the question where files do not last.

## Verify

- Every new title contains all protected terms for its page
- Length numbers are presented as guidance, not as limits
- A baseline exists for every changed page before release
- A control group exists and its change is subtracted from the result
- Results use settled windows, starting at least 3 days after release
- Pages with lost protected-query clicks are listed for revert
- The last line is the question about keeping the report, unless it was already asked or files do not last

## Do not

- Generate titles from the page's current title or URL alone, without query data
- Put the same title template on 200 pages so every title reads the same
- Count a CTR gain caused by a position gain as a title win
- Call a test after 48 hours, or on preliminary data
- Push title changes to a CMS without the user's explicit approval

## Example transformations

**Before:** "New title for `/templates/invoice`: `Invoice Software for Small Business | ExampleCo`."

**After:** "80% of clicks on `/templates/invoice` come from `free invoice template`, `invoice template word`, and `printable invoice`. Protected terms: free, template, word, printable. New title: `Free Invoice Template (Word, PDF, Printable) | ExampleCo` (54 chars). The software angle goes to an H2."

**Before:** "We changed 40 titles last week and CTR went up 0.6 pp. It worked."

**After:** "Treated pages: CTR 2.9% → 3.4% (+0.5 pp) over `[T0+3 .. T0+30]` vs the 28 days before. Control pages: 3.0% → 3.3% (+0.3 pp), a seasonal lift. Net title effect: +0.2 pp at stable position. 3 pages lost over 20% of protected-query clicks; revert those."
