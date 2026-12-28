---
name: page-type-url-segmentation
description: Segment Google Search Console URLs by page template (PDP, collection, blog, local) and avoid 1,000-row cap undercounting. Use when the user asks to group pages by URL structure, compare blog vs product performance, or pull full-coverage site totals.
---

# Page-Type Segmentation and Row Caps

Bucket URLs by site template before comparing SEO health, and never sum truncated query tables as site totals.

## The core rule

**Never sum a top-N `query` or `page` export and call it the site total, and never evaluate template health without grouping URLs by page type.** GSC's row limits and anonymized-query stripping make summed detail rows systematically smaller than unsegmented totals.

Workflow: `pull unsegmented site/filter totals first` → `inspect URL structure to define template buckets` → `bucket page rows by regex/prefix` → `disclose tail gap` → `run Verify`.

## Mechanics

1. **Two-step total + detail discipline.** Always fetch totals *without* `query` or `page` in `dimensions` (using `dimensions=[]` or `["date"]` + template `page` filter) to capture Google's true total including anonymized long-tail queries. Then pull `dimensions=["page"]` (`row_limit >= 5000`, up to `25000` per API page) for ranking URLs.
2. **Discover URL structure first.** Inspect top 100 `page` URLs to map actual templates (`PDP /product/*`, `Collection /category/*`, `Blog /blog/*`, `Local /locations/*`, `Docs /docs/*`) rather than guessing path prefixes.
3. **Bucket-level metrics.** Compute `page_count_with_impressions`, `clicks`, `impressions`, `CTR`, and `clicks / active_page` per template. Comparing 400 thin local pages against 20 pillar blog posts by raw clicks hides per-page efficiency.
4. **Zero-row page diagnosis.** When many known URLs show 0 GSC rows, separate three causes before guessing: (a) **crawl/indexation** (inspect sample URLs for `Crawled - currently not indexed` or canonical mismatch), (b) **zero demand** (no impressions exist), or (c) **property-scope mismatch** (`https://www.` vs `https://` vs `sc-domain:`).

## Saved work

- **Before pulling data:** if the project folder has `.search-seo-skills/`, use the `saved-work` skill to reuse its settings and compare with the last report.
- **After an answer with numbers from the user's data:** make this the last line, once in a conversation. Ask it too when the data has gaps or you list next steps: "Want me to keep this report and its settings in your project for next time?" Save only on a yes, with `saved-work`. Skip the question where files do not last.

## Verify

- Sitewide or template totals come from an unsegmented query (not summed from top-N `query` rows)
- URL template buckets match actual observed site paths (`PDP`, `blog`, `local`, `docs`, etc.)
- Detail export coverage `%` (`summed_detail_clicks / unsegmented_total_clicks`) is stated when using `row_limit`
- Zero-row URLs distinguish crawl/canonical issues from low search demand or property mismatch
- The last line is the question about keeping the report, unless it was already asked or files do not last

## Do not

- Report the sum of top 1,000 `query` rows as "total organic clicks"
- Compare blog traffic against product-page traffic without per-URL normalization
- Assume a URL has "0 impressions" when querying `https://example.com` instead of `sc-domain:example.com` or `https://www.example.com`

## Example transformations

**Before:** "Your site got 12,400 total clicks last month (sum of top 1,000 queries), and 33 product pages have zero rankings."

**After:** "Unsegmented site total is **18,900 clicks** (top 1,000 queries capture `65.6%`; the remaining 6,500 clicks are anonymized/long-tail). Bucketing by template shows `/blog/` (42 pages) drives 64% of clicks, `/products/` (38 pages) drives 29%, and the 33 zero-row `/providers/*` URLs are excluded by `noindex` / canonicalization to `/` rather than lack of demand."

**Before:** "Your blog is beating your local pages (8,000 vs 2,000 clicks)."

**After:** "Blog averages 200 clicks/active page (40 pages = 8,000 clicks, 3.1% CTR), whereas local landing pages average 12.5 clicks/page across 160 indexed URLs (2,000 clicks, 1.4% CTR) — pointing to template quality/uniqueness issues on local pages."
