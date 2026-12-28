---
name: index-coverage-audit
description: Diff the XML sitemap, the URLs with Search Console impressions, and URL Inspection status to find pages Google ignores and pages missing from the sitemap. Use when the user asks which sitemap URLs get no impressions, which pages with traffic are not in the sitemap, how much of the site is indexed, or for an index coverage audit.
---

# Index Coverage Audit

Compare three URL sets to find where the sitemap, Google's index and real search exposure disagree.

## The core rule

**Diff the sitemap URLs against the URLs with impressions, then inspect a sample; never infer index status from either list alone.** A URL with no impressions can still be indexed, and a URL with impressions can be missing from the sitemap, so only the diff plus inspection shows the real gap.

Workflow: `collect sitemap URLs` → `collect URLs with impressions` → `normalize and diff` → `inspect a sample per bucket` → `rank by business value` → `run Verify`.

## Mechanics

1. **Set A — sitemap URLs.** List sitemaps with the Sitemaps API, then read every URL from each file (expand index sitemaps). Do not use the `indexed` count; it is deprecated. For sitemap errors, use `sitemap-hygiene`.
2. **Set B — URLs with impressions.** Request dimension `page` over the full 16 months of retention. Paginate with `startRow` (`rowLimit` 25,000) until rows run out. The API caps rows on very large sites, and the UI export stops at 1,000 rows, so state if Set B may be incomplete. If no GSC data is available, run `gsc-setup-check`.
3. **Normalize before the diff.** Match protocol, host and trailing slash to the property. Strip `#` fragments. Keep query strings as written. On a Domain property, include every subdomain the sitemap covers.
4. **Build the buckets:**
   - **A not B** — in the sitemap, no impressions in 16 months.
   - **B not A** — impressions, not in the sitemap.
   - **A and B** — in both (healthy baseline).
5. **Inspect a sample.** The URL Inspection API allows 2,000 calls per day and 600 per minute per property. Sample from each bucket, for example 100 per bucket, weighted to high-value templates. Group results by `coverageState`. For a large batch, use `url-inspection-triage`.
6. **Read the buckets:**
   - A not B and indexed → indexed but not shown; a content or demand problem.
   - A not B and not indexed ("Crawled - currently not indexed", "Discovered - currently not indexed") → quality, internal links or crawl budget.
   - A not B with "Page with redirect", "Not found (404)", "Excluded by 'noindex' tag" → the sitemap lists the wrong URLs; remove them.
   - B not A, canonical and indexable → add to the sitemap.
   - B not A, parameter or duplicate URLs → check canonicals; do not add them.
7. **Rank by business value.** Tag each URL by template with `page-type-url-segmentation`. Fix money pages (product, pricing, category) before tag pages and archives.
8. **Report counts and rates.** Size of each set and bucket, the sampled share per `coverageState`, and an estimated count per bucket (sample rate × bucket size), labeled as an estimate.

## Saved work

- **Before pulling data:** if the project folder has `.search-seo-skills/`, use the `saved-work` skill to reuse its settings and compare with the last report.
- **After an answer with numbers from the user's data:** make this the last line, once in a conversation. Ask it too when the data has gaps or you list next steps: "Want me to keep this report and its settings in your project for next time?" Save only on a yes, with `saved-work`. Skip the question where files do not last.

## Verify

- All three sets were built, and their sizes are reported
- URLs were normalized before the diff
- Set B covers the full 16 months, with pagination and any row cap stated
- Inspection calls stayed within 2,000 per day per property
- Bucket estimates from samples are labeled as estimates
- Fixes are ranked by page template value
- The last line is the question about keeping the report, unless it was already asked or files do not last

## Do not

- Report "not indexed" for a URL only because it has no impressions
- Use the deprecated sitemap `indexed` count
- Build Set B from a 1,000-row UI export without saying it is incomplete
- Add parameter or duplicate URLs to the sitemap because they get impressions

## Example transformations

**Before:** "Your sitemap has 12,000 URLs but only 7,100 get impressions, so 4,900 pages are not indexed."

**After:** "4,900 sitemap URLs had no impressions in 16 months. In a 100-URL sample: 38 indexed, 41 'Crawled - currently not indexed', 21 'Page with redirect'. So about 1,000 sitemap entries are redirects to remove (estimate), and about 2,000 pages need quality or link work. 1,860 of the 4,900 are product pages; start there."

**Before:** "Everything with traffic is in the sitemap."

**After:** "640 URLs with impressions are not in the sitemap. 410 are `?color=` variants that self-canonicalize to the base product; fix those canonicals. 230 are blog posts missing from the blog sitemap; add them."
