---
name: keyword-discovery-from-gsc
description: Mine existing Google Search Console query demand around a topic, product or category to plan a new page or section. Use when the user asks which queries relate to a product category, whether a term has any demand, what keywords to target for a new page, or wants a keyword list from GSC to send to a volume tool.
---

# Keyword Discovery from GSC

Find every query the site already earns impressions for around a topic, group it, and show which page owns it today.

## The core rule

**Treat GSC impressions as evidence that the site appears for a query, never as search volume, and never read zero impressions as zero demand.** GSC shows only searches where your site was shown; a term you do not rank for has zero impressions even when thousands of people search it.

Workflow: `define topic terms and variants` → `pull query × page with regex filters` → `cluster queries` → `map clusters to current pages` → `flag gaps for a volume tool` → `run Verify`.

## Mechanics

1. **Get data first.** If no Search Console tool or export is available, run `gsc-setup-check`. Use the last 16 months of settled data for discovery; demand for niche terms is sparse.
2. **Build the term set before querying.** List head terms, synonyms, singular and plural, common misspellings, abbreviations, and the same terms in every language the site serves (including transliterations, such as Latin-script spellings of Arabic or Japanese terms).
3. **Filter with RE2 regex.** Use the `query` dimension with `includingRegex`, for example `(trail|trial|trali)\s?(shoe|runner)` (RE2 matches anywhere in the query, so `shoe` also matches `shoes`). Add `excludingRegex` for brand terms and known noise (use `branded-vs-nonbranded-split`). Test the regex on a 1,000-row sample first and read the matches.
4. **Pull query × page.** Use `dimensions=["query","page"]`, `rowLimit` 25,000, paginate with `startRow`. Each row shows which URL Google shows for the query today.
5. **Group into clusters.** Group queries that share the same intent and head modifier (for example: price, size, vs, how to, near me). Use `query-intent-classification` for intent labels. Each cluster gets: query count, impressions, clicks, impression-weighted position, and the URL with most impressions.
6. **Map clusters to pages.** Classify each cluster:
   - **Owned:** one URL has at least 70% of impressions at position 10 or better. Improve that page; no new page.
   - **Split:** two or more URLs share impressions. Check `keyword-cannibalization-audit` before adding a third URL.
   - **Weak:** best position worse than 20, or the ranking URL does not match the intent. Candidate for a new page or section.
7. **Report gaps honestly.** For each term in the term set with zero impressions, write "no GSC evidence; demand unknown". Export those terms with the weak clusters as a plain list for an external keyword tool that provides search volume.
8. **Note the gaps in the data.** Anonymized queries are dropped from query rows, and the API returns only the top rows per day on large sites. State the share of page clicks the query rows explain.

## Saved work

- **Before pulling data:** if the project folder has `.search-seo-skills/`, use the `saved-work` skill to reuse its settings and compare with the last report.
- **After an answer with numbers from the user's data:** make this the last line, once in a conversation. Ask it too when the data has gaps or you list next steps: "Want me to keep this report and its settings in your project for next time?" Save only on a yes, with `saved-work`. Skip the question where files do not last.

## Verify

- Impressions are never labeled "search volume" or "demand size"
- Zero-impression terms are labeled "demand unknown", not "no demand"
- The regex was tested and covers misspellings and every site language
- Each cluster names the URL that currently ranks and its position
- Brand queries are excluded or shown in a separate group
- The window and settled end date are stated
- The last line is the question about keeping the report, unless it was already asked or files do not last

## Do not

- Rank clusters by impressions and call it market size
- Recommend a new page for a cluster that one URL already owns at position 1–5
- Rely on `contains` with one spelling when users type many variants
- Send the full raw query export to a third-party tool; send only the clean term list the user approves

## Example transformations

**Before:** "`trail running shoes waterproof` has 0 impressions in GSC, so nobody searches for it. Skip it."

**After:** "`trail running shoes waterproof` has 0 impressions in 16 months. That means example.com was never shown for it, not that nobody searches it. Added to the list for a volume check. Related cluster `waterproof trail shoe` (14 queries, 3,900 impressions) ranks at position 27 on `/blog/winter-running`: weak match, new section candidate."

**Before:** "The trail shoe category has 48,000 monthly searches based on GSC impressions."

**After:** "Across 16 months, 212 queries matching `(trail|trial)\s?(shoe|runner)` earned 48,000 impressions for example.com. That is how often our pages appeared, not market search volume. 3 clusters: `buy` (owned by `/c/trail-shoes`, pos 4.2), `vs` (split across 2 blog posts), `sizing` (weak, pos 31). Plan: a sizing section on `/c/trail-shoes`."
