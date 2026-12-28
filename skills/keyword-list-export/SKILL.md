---
name: keyword-list-export
description: Build a clean, deduplicated keyword list from Search Console queries to send to a third-party SEO tool for search volume and keyword difficulty. Use when the user asks to export keywords from GSC, build a keyword list for DataForSEO, Semrush or Ahrefs, get search volume for their GSC queries, or prepare queries for keyword enrichment.
---

# Keyword List Export

Turn raw Search Console queries into a short, clean list worth paying to enrich.

## The core rule

**Send each distinct keyword once, with its current page and position, and cap the list to what the tool will cost.** Raw query exports repeat near-duplicates and noise, so you pay to enrich the same keyword many times.

Workflow: `pull query + page` → `apply impression floor` → `normalize and merge near-duplicates` → `split brand vs non-brand` → `cap to budget` → `export` → `run Verify`.

## Mechanics

1. **Pull.** `query` + `page` dimensions, `searchType=web`, 90 settled days (or 28 on large sites), with the country filter the tool will use. Paginate with `startRow`; `rowLimit` max is 25,000 per request. Do not use the 1,000-row UI export for a full list.
2. **Impression floor.** Keep queries with `impressions >= 10` over the window on small sites, higher on large ones. State the floor and the number of rows it removed.
3. **Normalize text.** Lowercase, trim, collapse repeated spaces, and remove trailing punctuation. Keep the language's own characters.
4. **Merge near-duplicates.** Merge queries that differ only by word order, plural, a stop word (`the`, `a`, `for`), or a hyphen versus a space. Keep the variant with the most impressions as the keyword. Sum impressions and clicks across the merged group.
5. **One row per keyword.** Columns: `keyword`, `current_page` (the page with the most impressions for it), `position` (impression-weighted), `impressions`, `clicks`, `brand_flag`, `merged_variants`.
6. **Split brand vs non-brand** with `branded-vs-nonbranded-split`. Most enrichment budgets go to non-brand only.
7. **Cap to cost.** Ask or read the tool's price per keyword and the user's budget. Sort by impressions and keep the top N that fit. State N and the estimated cost.
8. **Label the numbers.** GSC impressions are not search volume: they count only searches where the site appeared. The tool's volume and difficulty are estimates from its own models.
9. **Sending is the user's call.** Write the file (CSV) and hand it over. Send it to an external tool only if the user asks.
10. **No data.** If no GSC tool or export is available, run `gsc-setup-check`.

## Saved work

- **Before pulling data:** if the project folder has `.search-seo-skills/`, use the `saved-work` skill to reuse its settings and compare with the last report.
- **After an answer with numbers from the user's data:** make this the last line, once in a conversation. Ask it too when the data has gaps or you list next steps: "Want me to keep this report and its settings in your project for next time?" Save only on a yes, with `saved-work`. Skip the question where files do not last.

## Verify

- The impression floor is stated with the count of rows removed
- No two rows share the same normalized keyword
- Each row has keyword, current page, weighted position and impressions
- Brand and non-brand are flagged or split
- The list size fits the stated budget, and the output says impressions are not volume
- The last line is the question about keeping the report, unless it was already asked or files do not last

## Do not

- Send all 40,000 raw query rows to a paid tool
- Call GSC impressions "search volume"
- Present the tool's volume or difficulty as exact
- Drop the page column, so the enriched list cannot be acted on

## Example transformations

**Before:** "Here are your 38,412 GSC queries as a CSV — upload them to the tool for volume."

**After:** "38,412 query rows → 6,870 after a 10-impression floor → 4,105 after normalization and near-duplicate merges → 3,240 non-brand. At $0.002 per keyword that costs about $6.50; the full list fits your budget. Each row keeps current page, weighted position and impressions. Impressions are not volume; the tool's volume is an estimate."

**Before:** "`budget templates` has 9,000 monthly searches because GSC shows 9,000 impressions."

**After:** "`budget templates` (merged with `budget template` and `templates for budget`) had 9,000 impressions in 90 days. That counts only searches where the site appeared. Send it to the tool for an estimated volume."
