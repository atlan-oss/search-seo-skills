---
name: migration-outage-and-decay
description: Prioritize 404/301 redirects, pinpoint outage inflection dates, and audit post-migration or content decay in Google Search Console. Use when the user asks to map 301 redirects, prioritize 404 URLs, find when impressions dropped/stopped, or audit post-migration SEO recovery.
---

# Migration, Outage, and Decay

Value retired or decaying URLs by historical query clicks and pinpoint inflection dates on daily series.

## The core rule

**Pick 301 redirect targets and prioritize 404s by historical query-click demand, never by URL slug similarity alone.** For outages or migrations, pinpoint the exact inflection day on daily subdomain/path series before comparing pre/post recovery.

Workflow: `pull 90-180d pre-change page+query baseline` → `pinpoint exact daily inflection date` → `prioritize URLs by historical clicks & impressions` → `match 301 targets by top queries` → `run Verify`.

## Mechanics

1. **Pinpoint exact outage/migration date.** Pull `dimensions=["date"]` filtered to the affected `page` prefix or subdomain across 90–180 days. Identify the exact date impressions/clicks crossed zero or stepped down (for live outages, also check `dataState="all"`).
2. **Preserve pre-outage query inventory.** Before or right after a URL goes 404/NXDOMAIN, export `dimensions=["page", "query"]` over the last 90–180 days (raising `row_limit` >= 5000). Once deindexed, historical queries preserve the exact intent map.
3. **Prioritize 404/retired URLs by SEO equity.** Rank broken or retired URLs by `(historical_clicks * 10 + historical_impressions)` rather than alphabetical path order. Fix top-decile equity leaks first.
4. **Query-matched 301 targets.** Choose each retired URL's 301 destination from the live page whose topic satisfies its **top 3–5 historical queries**, not a generic `/blog/` or homepage redirect (Google treats mass homepage redirects as soft 404s).
5. **Post-migration recovery tracking.** Compare equal-day settled post-cutover windows against pre-migration same-day baselines, segmented by `old domain/path` vs `new domain/path`.

## Saved work

- **Before pulling data:** if the project folder has `.search-seo-skills/`, use the `saved-work` skill to reuse its settings and compare with the last report.
- **After an answer with numbers from the user's data:** make this the last line, once in a conversation. Ask it too when the data has gaps or you list next steps: "Want me to keep this report and its settings in your project for next time?" Save only on a yes, with `saved-work`. Skip the question where files do not last.

## Verify

- Exact inflection date is identified from daily `date` series (not guessed from monthly summaries)
- Retired/404 URLs are ranked by historical clicks and impressions, not count of URLs
- Proposed 301 destinations match the retired URL's top historical queries (avoiding mass homepage redirects)
- Pre/post migration comparisons use equal-length settled windows
- The last line is the question about keeping the report, unless it was already asked or files do not last

## Do not

- Redirect dozens of retired articles to `/` (risks soft-404 classification and loses keyword equity)
- Choose a 301 target solely by matching path words without checking what queries actually drove clicks
- Consolidate or delete a page before checking non-obvious queries where it is the sole ranking URL

## Example transformations

**Before:** "We found 120 404 URLs. Redirect all `/resources/*` pages to `/blog/`."

**After:** "Daily series shows `/resources/` impressions stopped abruptly on Oct 18 (NXDOMAIN cutover). Exporting 90-day pre-outage `page + query` reveals **9 URLs generated 84% of historical clicks** (14,200 clicks). Map each of those 9 to its query-matched replacement (e.g., `/resources/soc2-checklist` → `/security/soc2-guide` matching `soc2 audit checklist`), rather than dumping all 120 onto `/blog/`."

**Before:** "Traffic dropped 40% after the Nov 19 migration."

**After:** "Comparing settled days Nov 21–30 (10d) vs pre-migration Nov 9–18 (10d), `.com` clicks recovered to 88% of baseline (4,400 vs 5,000), while the remaining -12% deficit is concentrated in 4 unredirected `/docs/v1/*` paths."
