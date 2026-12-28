---
name: url-inspection-triage
description: Batch-inspect a list of URLs with the Search Console URL Inspection API within quota, group them by index problem, and map each group to its fix. Use when the user asks to inspect many URLs, why pages are not indexed, check Google-selected canonicals, find "Crawled - currently not indexed" pages, or triage a coverage report.
---

# URL Inspection Triage

Inspect URLs in batches, group the results by cause, and give one fix per group.

## The core rule

**Group inspection results by cause and fix each group, never URL by URL.** A list of 500 single verdicts hides the 3 causes behind them, and the URL Inspection API reports Google's indexed version, not the live page.

Workflow: `build and dedupe the URL list` → `plan the quota` → `inspect in batches` → `group by cause` → `map groups to fixes` → `run Verify`.

## Mechanics

1. **Build the list.** Take URLs from the user, a sitemap, or a `page` query. Dedupe them. Keep only URLs inside the property (`inspectionUrl` must belong to `siteUrl`). If no GSC tool is available, run `gsc-setup-check`.
2. **Plan the quota.** Per property: 2,000 calls per day and 600 per minute. Over 2,000 URLs, sample by template or split across days, and say so. Pace calls under 600 per minute. Retry a rate-limit error once after a pause; do not loop.
3. **Know what the API shows.** It returns Google's indexed version and last crawl. It has no live test, so fixes made after `lastCrawlTime` do not show yet. Tell the user to run the live test in the Search Console UI for single URLs.
4. **Capture the fields.** For each URL: `verdict`, `coverageState`, `indexingState`, `robotsTxtState`, `pageFetchState`, `lastCrawlTime`, `googleCanonical`, `userCanonical`, `crawledAs`, sitemaps, and `referringUrls`.
5. **Group by cause, in this order:**
   - **Blocked:** `robotsTxtState` disallowed or "Blocked by robots.txt" → fix robots.txt if the page should rank.
   - **Fetch error:** `pageFetchState` not successful, "Not found (404)", "Soft 404" → fix the server response, or remove the URL from links and sitemaps.
   - **Noindex:** "Excluded by 'noindex' tag" → remove the tag if the page should rank.
   - **Redirect:** "Page with redirect" → update internal links and sitemaps to the target URL.
   - **Canonical mismatch:** `googleCanonical` differs from `userCanonical`, or "Duplicate, Google chose different canonical than user" → merge duplicates, align canonical tags, internal links and sitemap URLs.
   - **Alternate:** "Alternate page with proper canonical tag" → expected; no action.
   - **Not indexed by choice:** "Crawled - currently not indexed" → improve content and internal links. "Discovered - currently not indexed" → improve internal links and crawl paths.
   - **Unknown:** "URL is unknown to Google" → link to it and list it in a sitemap.
   - **Indexed:** "Submitted and indexed" → no index action.
6. **Flag stale crawls.** Mark `lastCrawlTime` older than 90 days on important URLs (state the threshold). Stale crawls slow down every fix.
7. **Report a table.** Group, URL count, share, example URLs (3 max), fix, owner. Then list the URLs per group in a file or table.

## Saved work

- **Before pulling data:** if the project folder has `.search-seo-skills/`, use the `saved-work` skill to reuse its settings and compare with the last report.
- **After an answer with numbers from the user's data:** make this the last line, once in a conversation. Ask it too when the data has gaps or you list next steps: "Want me to keep this report and its settings in your project for next time?" Save only on a yes, with `saved-work`. Skip the question where files do not last.

## Verify

- Calls stayed within 2,000 per day and 600 per minute per property
- Every inspected URL is inside the property
- Each URL is in exactly one cause group
- Canonical mismatch is checked field by field (`googleCanonical` vs `userCanonical`)
- The report says the results show the indexed version, not a live test
- Each group has one fix
- The last line is the question about keeping the report, unless it was already asked or files do not last

## Do not

- Inspect the same URL again to "refresh" it; the API does not trigger a recrawl
- Recommend Google's Indexing API for ordinary pages (it is only for JobPosting and BroadcastEvent pages)
- Treat "Alternate page with proper canonical tag" as an error
- Claim a fix worked before `lastCrawlTime` is newer than the fix date

## Example transformations

**Before:** "I inspected 400 URLs. Here are 400 verdicts."

**After:** "400 URLs, 4 groups: 212 'Submitted and indexed'; 96 canonical mismatch (Google picks the `?ref=` version, so fix internal links that add `?ref=`); 61 'Crawled - currently not indexed', all thin tag pages; 31 'Page with redirect' still in the sitemap."

**Before:** "We fixed the noindex yesterday, but inspection still shows it, so the fix failed."

**After:** "`lastCrawlTime` is 12 days ago, before the fix. The API shows the indexed version, not the live page. Run the live test in the Search Console UI to confirm, then wait for a recrawl."
