---
name: new-site-launch-tracking
description: Track the first weeks of a new site, section or page in Google Search Console, from indexing to first impressions, first queries and first clicks. Use when the user asks "any impressions yet", "is the new page indexed", "which queries gave the first impressions", "how is the launch doing", or wants a moment-zero baseline for a new section.
---

# New Site Launch Tracking

Measure a launch by indexing progress and first signals, not by rankings.

## The core rule

**In the first weeks after launch, report indexing progress and first signals, and never judge rankings.** Early positions jump around while Google tests the new URLs, so a verdict from week 1 data is noise presented as a finding.

Workflow: `define the launch scope and date` → `check indexing on key URLs and sitemap` → `pull first impressions, queries, clicks` → `label fresh data` → `set the next check date` → `run Verify`.

## Mechanics

1. **Define the scope.** Write down the launch date and the URL scope: a whole property, a folder (`page` filter `contains /guides/`), or a list of exact URLs. Use `includingRegex` (RE2) for several folders. If no GSC data is available, run `gsc-setup-check`.
2. **Check the sitemap.** Use the Sitemaps API `get` on the sitemap that lists the new URLs. Report `lastSubmitted`, `lastDownloaded`, `isPending`, `errors` and `warnings`. If `lastDownloaded` is empty or before the launch date, Google has not read the new sitemap yet. For deeper checks, use `sitemap-hygiene`.
3. **Inspect the key URLs.** Run the URL Inspection API on 5–20 key URLs (home, hubs, top money pages). Report `coverageState`, `lastCrawlTime` and `googleCanonical` for each. "URL is unknown to Google" and "Discovered - currently not indexed" are normal in the first days. For a large batch, use `url-inspection-triage`.
4. **Pull first signals.** Query from the launch date to today with dimensions `date`, then `query`, then `page`, filtered to the scope. Report: first date with impressions, first date with a click, count of URLs with impressions, and the queries that produced the first impressions.
5. **Use fresh data, and label it.** Use `dataState: "all"` so the last 2–3 days appear. Mark every number from those days as **preliminary**. For settled comparisons, follow `settled-window-and-deltas`.
6. **Read sums with care.** Query rows exclude anonymized queries, so take totals from a request with only the `date` dimension. On a new site, most early queries can be anonymized.
7. **Set realistic timelines.** State them as ranges, not promises:
   - Days 1–14: crawling and first indexing; some key URLs may be indexed.
   - Weeks 2–8: first impressions and queries grow; positions change a lot.
   - Months 2–6: positions start to settle; first fair comparison of trends.
8. **Report as a tracker.** One table per check: date, URLs indexed / inspected, URLs with impressions, impressions, clicks, new queries. Add the next check date (weekly in the first 8 weeks).

## Saved work

- **Before pulling data:** if the project folder has `.search-seo-skills/`, use the `saved-work` skill to reuse its settings and compare with the last report.
- **After an answer with numbers from the user's data:** make this the last line, once in a conversation. Ask it too when the data has gaps or you list next steps: "Want me to keep this report and its settings in your project for next time?" Save only on a yes, with `saved-work`. Skip the question where files do not last.

## Verify

- The launch date and URL scope are stated
- Key URLs were inspected, and each `coverageState` is reported
- Sitemap `lastDownloaded` is compared with the launch date
- Every number from the last 3 days is labeled preliminary
- Totals come from a `date`-only request, not from summed query rows
- No ranking or "SEO is failing" verdict appears before week 8
- The last line is the question about keeping the report, unless it was already asked or files do not last

## Do not

- Call the launch a failure because week 1 has few impressions
- Recommend Google's Indexing API for ordinary pages (it is only for JobPosting and BroadcastEvent pages)
- Treat preliminary `dataState: "all"` numbers as final
- Read average position from 3 days and 40 impressions as a ranking

## Example transformations

**Before:** "The new /guides/ section ranks at position 47 after 5 days. The content is not working."

**After:** "5 days after launch: 9 of 12 key /guides/ URLs are 'Submitted and indexed'. 3 are 'Discovered - currently not indexed'. The section has 310 impressions (the last 2 days are preliminary) from 41 queries, and 0 clicks. This is a normal start. Position is not a fair signal yet. Next check: Monday."

**Before:** "Search Console shows no data for the new page, so Google can't see it."

**After:** "URL Inspection shows 'URL is unknown to Google', and the sitemap's `lastDownloaded` is 2 days before the launch. Google has not read the updated sitemap yet. Add an internal link from the home page and check `lastDownloaded` again in 3–5 days."
