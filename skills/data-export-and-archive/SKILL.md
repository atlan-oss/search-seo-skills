---
name: data-export-and-archive
description: Export full page x query x date Search Console data before it ages past 16 months or before a site or subdomain goes offline, and check the export against property totals. Use when the user asks to export all GSC data, archive or back up Search Console history, preserve data for an offline subdomain, beat the 1,000-row export limit, or set up BigQuery bulk export.
---

# Data Export and Archive

Save the full detail before Google deletes it, then prove the archive matches the property totals.

## The core rule

**Export page x query x date in small chunks and reconcile every chunk against the property total before you call the archive complete.** One large request hits row caps and returns a partial file that looks complete.

Workflow: `fix scope and deadline` → `pull daily totals` → `pull detail by day and page chunk` → `write files and manifest` → `reconcile against totals` → `run Verify`.

## Mechanics

1. **Fix the deadline.** Search Console keeps 16 months. The oldest day drops off each day. For a site or subdomain going offline, export now: its data stays in GSC for the 16 months but stops growing, and a property removal or lost access ends it sooner. If no data source is available, run `gsc-setup-check`; pick the property with `gsc-property-resolution`.
2. **Pull the reference totals first.** For each `searchType` you archive (`web`, then `image`, `video`, `news`, `discover`, `googleNews` if used), request `dimensions=["date"]` over the full range. These are the checksum targets.
3. **Chunk by date.** Request one day at a time: `startDate = endDate = D`, `dimensions=["date","page","query"]`. Add `country` and `device` only if the user needs them; each extra dimension multiplies rows.
4. **Chunk by page when a day is large.** If a day returns 25,000+ rows across pages, split it by `page` filter (`includingRegex` per folder, e.g. `^https://www\.example\.com/blog/`). Each filtered request returns its own top rows, so the split usually recovers rows that the per-day cap (roughly 50,000 rows per search type) cuts off. Confirm with the reconcile step, not by assumption.
5. **Paginate inside each chunk.** `rowLimit=25000`, `startRow` steps of 25,000 until a short page.
6. **Use final data.** Use `dataState="final"` (default) and stop at the latest settled day. See `settled-window-and-deltas`.
7. **File layout.** One file per search type per month: `gsc/<property>/<searchType>/YYYY-MM.parquet` (or `.csv.gz`). Columns: `date, page, query, country, device, clicks, impressions, ctr, position`. Add `manifest.json` with property, date range, `searchType`, `dataState`, dimensions, row count per day, pull timestamp.
8. **Reconcile.** Per day: `detail_clicks / total_clicks`. Expect less than 100% because of anonymized queries (see `totals-vs-top-n-integrity`). Also save a `page`-only pull per day; its click sum should be close to the total. Flag any day below the site's normal coverage as an incomplete chunk and re-pull it.
9. **Turn on BigQuery bulk export for the future.** Recommend it in Settings → Bulk data export. It writes `searchdata_site_impression` and `searchdata_url_impression` daily with no row cap, from the day it starts. It has no backfill, so the API export above is still needed for past days. The owner must enable it; do not change the setting for them.

## Verify

- Reference totals exist per day and per `searchType` archived
- Every day in the range has a detail file entry and a row count in the manifest
- Daily coverage % is computed and low days were re-pulled or flagged
- The manifest records property, `dataState`, dimensions and pull date
- The report states the oldest day saved and the date it would have expired

## Do not

- Use the 1,000-row UI export as the archive
- Pull 16 months of `page,query` in one request
- Mark the archive complete because the file is large
- Expect BigQuery bulk export to fill in past data
- Delete the property, sitemaps or users after export

## Example transformations

**Before:** "I exported 25,000 rows of page + query for the last 16 months, so the subdomain's data is saved."

**After:** "One request capped at 25,000 rows, so most of 16 months is missing. I pulled `help.example.com` day by day (486 days, 1.9M rows), split 41 large days by folder, and saved monthly Parquet files with a manifest. Detail rows hold 72–81% of daily clicks; the rest are anonymized queries. A `page`-only pull matches daily totals within 2%."

**Before:** "Turn on BigQuery export and you will have all your history."

**After:** "BigQuery bulk export starts on the day you turn it on and has no backfill. Turn it on now for future days. For the past 16 months, we still need the chunked API export."
