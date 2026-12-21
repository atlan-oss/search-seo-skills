---
name: totals-vs-top-n-integrity
description: Keep Search Console totals honest when query or page rows are capped, anonymized, or counted per URL. Use when the user asks for total clicks or impressions, why query rows don't add up to the total, how many rows the API returns, startRow pagination, byProperty vs byPage, or what share of traffic a top-N list covers.
---

# Totals vs Top-N Integrity

Take totals from a total request; treat row lists as a sample with stated coverage.

## The core rule

**Never report a sum of query or page rows as the site total.** Anonymized queries, row caps and per-URL counting make row sums too low or too high, so the "total" silently changes with the dimension you picked.

Workflow: `pull the property total with no query/page dimension` → `pull detail rows with pagination` → `compute coverage %` → `label every top-N table with its coverage` → `run Verify`.

## Mechanics

1. **Total request first.** Get totals with `dimensions=[]` or `["date"]`, plus any `country`, `device` or `page` filter the scope needs. This is the only true total. If no data source is available, run `gsc-setup-check`.
2. **Anonymized queries.** Google drops rare and private queries from query-level rows. The sum of `query` rows is lower than the total, often by a large share on long-tail sites. The gap is not lost traffic; it is hidden queries.
3. **Row limits.** `rowLimit` max is 25,000 per request. Paginate with `startRow` = 0, 25,000, 50,000 … until a page returns fewer rows than `rowLimit`. The API also caps returned rows (roughly the top 50,000 rows per day per search type for query/page data), so very large sites never get every row.
4. **UI exports.** The Performance report export stops at 1,000 rows per table. Never treat it as complete.
5. **byProperty vs byPage.** With the `page` dimension or a page filter, the API counts impressions per URL (`byPage`). If two URLs from the site show for one search, both count. Page-row sums can exceed the property total. Use `aggregationType=byProperty` (default without `page`) for totals.
6. **Coverage %.** `coverage = sum(metric in captured rows) / property total for the same window and filters`. Report it for clicks and impressions separately. Example: "Top 500 queries cover 61% of clicks and 38% of impressions."
7. **Recompute ratios from sums.** CTR = clicks / impressions from totals. Average position is impression-weighted. See `settled-window-and-deltas`.
8. **Same window, same filters.** The total and the rows must share `startDate`, `endDate`, `searchType`, `dataState` and filters, or coverage % means nothing.

## Verify

- Every headline total came from a request with no `query` or `page` dimension
- Pagination ran until a short page, or the report says where it stopped
- Every top-N table states its coverage % of clicks and impressions
- Page-level sums are never compared to the property total without the `byPage` caveat
- Total and detail requests used identical dates, `searchType`, `dataState` and filters

## Do not

- Say "the site got X clicks" from the sum of a query export
- Treat the gap between query sums and totals as a tracking bug
- Stop at the first 25,000 rows without saying so
- Compare page-row sums with property totals as if both used `byProperty`

## Example transformations

**Before:** "Summing the 1,000-row Queries export, the site got 18,400 clicks in March."

**After:** "The property total for March (no query dimension) is 31,200 clicks. The 1,000 exported queries hold 18,400 of them, so the list covers 59% of clicks. The other 41% sits in anonymized and lower-ranked queries."

**Before:** "Pages had 2.4M impressions but the site total is 1.9M, so the data is broken."

**After:** "Page rows use `byPage` counting. One search that shows two of your URLs counts twice. The `byProperty` total, 1.9M, is the correct site figure. The 0.5M gap shows how often several of your URLs appear for the same search."
