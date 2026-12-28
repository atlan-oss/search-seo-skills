---
name: sitemap-hygiene
description: Audit the sitemaps a Search Console property has, find errors, stale downloads and bad URLs in them, and change sitemaps only with the user's confirmation. Use when the user asks to check sitemaps, why a sitemap has errors or is pending, whether the sitemap lists redirects or 404s, to submit a new sitemap, or to delete an old one.
---

# Sitemap Hygiene

Check that every sitemap is read, valid and lists only canonical, indexable URLs.

## The core rule

**A sitemap must list only canonical, indexable, 200-status URLs, and you submit or delete a sitemap only after the user confirms.** A sitemap full of redirects and 404s tells Google the list is unreliable, and an unconfirmed submit or delete changes the user's property.

Workflow: `list sitemaps` → `check status fields` → `check size limits` → `sample URLs with inspection` → `propose fixes` → `confirm any write` → `run Verify`.

## Mechanics

1. **List sitemaps.** Use the Sitemaps API `list` for the property. If no GSC tool is available, run `gsc-setup-check`. Report each `path`, `isSitemapsIndex`, `lastSubmitted`, `lastDownloaded`, `isPending`, `errors`, `warnings`, and `contents[].submitted` per type.
2. **Do not use `indexed`.** The `contents[].indexed` count is deprecated. For index status, use `index-coverage-audit`.
3. **Flag status problems:**
   - `errors` > 0 → open the sitemap and fix the format or the failing URLs.
   - `isPending: true` for days → Google has not processed it yet; check again before acting.
   - `lastDownloaded` older than the site's content changes (state the threshold, for example 30 days) → check that the sitemap URL returns 200 and that robots.txt lists it.
   - Sitemaps the user no longer serves → candidates to delete.
4. **Check index sitemaps.** If `isSitemapsIndex` is true, list each child sitemap and check it the same way. Every child must sit inside the property.
5. **Check size limits.** One sitemap file holds at most 50,000 URLs and 50 MB uncompressed. Split larger files and list them in an index sitemap.
6. **Sample the listed URLs.** Inspect a sample per sitemap (for example 50) with the URL Inspection API, within 2,000 calls per day per property. Flag URLs with "Page with redirect", "Not found (404)", "Soft 404", "Excluded by 'noindex' tag", "Blocked by robots.txt", or a `googleCanonical` that differs from the listed URL. Report the bad share per sitemap. For large batches, use `url-inspection-triage`.
7. **Propose, then confirm writes.** Submit and delete need Owner or Full permission; check the permission level first. Before any write, show the exact action (`submit` or `delete`), the property and the sitemap path, and wait for an explicit yes. Deleting a sitemap in Search Console does not remove the file or its URLs from Google.

## Saved work

- **Before pulling data:** if the project folder has `.search-seo-skills/`, use the `saved-work` skill to reuse its settings and compare with the last report.
- **After an answer with numbers from the user's data:** make this the last line, once in a conversation. Ask it too when the data has gaps or you list next steps: "Want me to keep this report and its settings in your project for next time?" Save only on a yes, with `saved-work`. Skip the question where files do not last.

## Verify

- Every sitemap and index child is listed with its status fields
- The deprecated `indexed` count is not used anywhere
- Files over 50,000 URLs or 50 MB are flagged
- A URL sample per sitemap was inspected, and the bad share is reported
- No submit or delete ran without the user's explicit confirmation
- Permission (Owner or Full) was confirmed before any write
- The last line is the question about keeping the report, unless it was already asked or files do not last

## Do not

- Submit or delete a sitemap because it "looks right" without a confirmed yes
- Report "indexed" coverage from the sitemap `indexed` count
- Keep redirected, 404 or noindex URLs in a sitemap
- Resubmit an unchanged sitemap again and again to speed up indexing

## Example transformations

**Before:** "Your sitemap says 8,200 submitted and 3,100 indexed, so 62% of pages are not indexed."

**After:** "The `indexed` count is deprecated, so I did not use it. `/sitemap-products.xml` lists 8,200 URLs and was downloaded 2 days ago with 0 errors. In a 50-URL sample, 9 are 'Page with redirect' and 2 are 'Not found (404)', a 22% bad share. Regenerate the file from final canonical URLs."

**Before:** "I found an old sitemap and deleted it for you."

**After:** "`/old-sitemap.xml` was last downloaded 14 months ago and lists 1,200 URLs. In a 50-URL sample, 46 redirect. I propose to delete it from `sc-domain:example.com`. You have Owner permission. Reply 'yes, delete /old-sitemap.xml' to confirm."
