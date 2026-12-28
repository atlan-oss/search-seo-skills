---
name: page-deep-dive
description: Analyze one URL end to end in Google Search Console, from totals and full query census to index status and cannibalizing URLs, ending in ranked quick wins. Use when the user gives one exact URL and asks for a deep dive, everything about this page, why this page underperforms, or quick wins for a product or landing page.
---

# Page Deep Dive

Run every Search Console check on one URL in a fixed order, then rank the fixes.

## The core rule

**Analyze the exact URL over a window with enough impressions, and end with ranked quick wins, not a data dump.** A 28-day pull on a thin page produces noise, and a deep dive without a ranked list leaves the user with nothing to do.

Workflow: `confirm property and exact URL` → `size the window` → `pull totals, queries, splits` → `inspect index status` → `check cannibalization` → `rank quick wins` → `run Verify`.

## Mechanics

1. **Get data first.** If no Search Console tool or export is available, run `gsc-setup-check`. The URL must sit inside the property, or URL Inspection fails.
2. **Size the window.** Start with the last 28 settled days (`settled-window-and-deltas`). If the page has fewer than 1,000 impressions, extend to 90 days. If still under 200, extend to the full 16 months and say the page is thin.
3. **Totals.** Filter `page` `equals` the exact URL with only `date` (or no) dimension. Report clicks, impressions, CTR from sums, impression-weighted position, and the daily trend.
4. **Full query census.** Pull `dimensions=["query"]` for the page with `rowLimit` 25,000 and paginate with `startRow`. Report the share of page clicks the query rows explain; the gap is anonymized queries. Use `page-copy-and-h1-alignment` for the 80%-of-clicks core set.
5. **Position bands.** Bucket queries into 1–3, 4–10, 11–20, 21+ with clicks and impressions per band. Apply `striking-distance-and-ctr-bleed` for band actions and the impression floor.
6. **Device and country.** Pull `device` and `country` for the page. Apply `geo-and-device-seo-split` when one segment's position or CTR differs by more than 2 positions or 30% relative CTR.
7. **Search appearance.** Pull `searchAppearance` for the page. Apply `rich-results-and-search-appearance`; do not sum appearance rows into totals.
8. **Index status.** Call the URL Inspection API once (quota 2,000/day per property). Report `verdict`, `coverageState`, `googleCanonical` vs `userCanonical`, `lastCrawlTime`, `crawledAs`, `robotsTxtState`, and `richResultsResult`. This is Google's indexed version, not a live test. For problems, hand off to `url-inspection-triage`.
9. **Cannibalizing URLs.** Pull `["query","page"]` filtered to the page's top 20 queries, without the page filter. List other site URLs with at least 10% of a query's impressions. Apply `keyword-cannibalization-audit` to classify.
10. **Ranked quick wins.** List at most 7 fixes. Score each by `estimated added clicks per month`, using current impressions × a realistic CTR gain, and divide by effort (S=1, M=2, L=4). Index or canonical problems rank first, because they block everything else.

## Saved work

- **Before pulling data:** if the project folder has `.search-seo-skills/`, use the `saved-work` skill to reuse its settings and compare with the last report.
- **After an answer with numbers from the user's data:** make this the last line, once in a conversation. Ask it too when the data has gaps or you list next steps: "Want me to keep this report and its settings in your project for next time?" Save only on a yes, with `saved-work`. Skip the question where files do not last.

## Verify

- The window length and reason are stated, with settled end date
- Totals come from a page-filtered request without the `query` dimension
- The census reports what share of clicks query rows explain
- URL Inspection fields are quoted as returned, with `lastCrawlTime`
- Cannibalizing URLs are listed with their impression share
- Quick wins are ranked by a stated score, with index problems first
- The last line is the question about keeping the report, unless it was already asked or files do not last

## Do not

- Use `contains` on the slug when the user gave an exact URL, unless you report variants separately
- Present a URL Inspection result as a live test
- Restate the full rules of the sub-skills instead of applying them
- End with observations and no ranked action list

## Example transformations

**Before:** "`https://www.example.com/products/trail-shoe` had 12 clicks in 28 days. Not much data to work with."

**After:** "28 days gave 410 impressions, so I extended to 16 months: 9,800 impressions, 214 clicks, position 14.6. URL Inspection: `Duplicate, Google chose different canonical than user`; `googleCanonical` is `/products/trail-shoe?color=black`. Quick win 1: fix the canonical (blocks all else). Quick win 2: 6 queries at position 8–12 with 3,100 impressions need a sizing section."

**Before:** "Here are the top 1,000 queries for the page, the device table and the country table."

**After:** "Query rows explain 81% of 2,340 clicks. Mobile ranks 3.2 positions worse than desktop on the top 5 queries. `/blog/trail-shoe-guide` takes 34% of impressions for `best trail shoe`. Ranked fixes: (1) mobile layout check, est. +120 clicks/month; (2) differentiate the blog post, est. +60."
