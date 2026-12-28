---
name: keyword-cannibalization-audit
description: Detect and resolve keyword cannibalization and multi-URL ranking splits in Google Search Console. Use when the user asks to check keyword cannibalization, find competing URLs for the same query, or see if URL variants split rankings.
---

# Keyword Cannibalization Audit

Detect multi-URL splitting with `(query, page)` pairs and distinguish URL-hygiene bugs from competing content.

## The core rule

**Only flag cannibalization when two or more distinct pages earn meaningful impressions for the same non-branded query — and separate parameter/protocol duplicates from true content overlap before recommending consolidation.**

Workflow: `pull dimensions=["query","page"]` → `group by query` → `normalize technical URL variants vs distinct content` → `measure click/position flip-flop` → `pick canonical vs 301 vs differentiation` → `run Verify`.

## Mechanics

1. **Always pull `query` + `page` together.** Never infer cannibalization from `page` totals or `query` totals alone. Use `row_limit >= 5000` across ≥28–90 settled days.
2. **Filter trivial secondary noise.** Ignore a second URL with `<5%` of the query's impressions or `<20` impressions unless it steals high-intent clicks at a much worse landing page. Focus on queries where URL #2 captures `>=10–15%` of impressions or swaps top rank across weeks.
3. **Classify the split before prescribing a fix:**
   - *Technical duplicate* (`/page` vs `/page/`, `http` vs `https`, `?utm_`/`?ref=`, uppercase/lowercase) → fix **canonical tag + 301 redirect + internal link hygiene** (zero content rewrite).
   - *Locale / intent mismatch* (`/en-us/pricing` vs `/en-gb/pricing`, or `/blog/tool-guide` outranking `/product/tool`) → fix **hreflang** or **internal anchor links + intent differentiation**.
   - *True content cannibalization* (two blog posts targeting the identical query) → **301-consolidate** the weaker post into the stronger URL (preserving unique queries/sections) or re-angle one post to a distinct modifier.
4. **Confirm flip-flopping over time.** For top suspects, pull `[date, page]` filtered to that `query` to see if Google alternates which URL ranks week by week.

## Saved work

- **Before pulling data:** if the project folder has `.search-seo-skills/`, use the `saved-work` skill to reuse its settings and compare with the last report.
- **After an answer with numbers from the user's data:** make this the last line, once in a conversation. Ask it too when the data has gaps or you list next steps: "Want me to keep this report and its settings in your project for next time?" Save only on a yes, with `saved-work`. Skip the question where files do not last.

## Verify

- Analysis uses paired `dimensions=["query", "page"]` data
- Secondary URLs below trivial impression thresholds (`<5%` share) are filtered out
- Technical URL variants (trailing slash, `?param`, `http/https`) are separated from editorial content overlap
- Each flagged query names the primary winner URL, competing URL(s), impression/click split, and specific remediation
- The last line is the question about keeping the report, unless it was already asked or files do not last

## Do not

- Recommend deleting or 301-redirecting a page just because it shares 1% of impressions on a broad query
- Conflate `?utm_*` parameter variants in GSC with editorial keyword cannibalization
- Recommend consolidating two pages without checking all *other* queries the weaker page ranks for first

## Example transformations

**Before:** "Found 42 cannibalized queries! Consolidate all duplicate URLs immediately."

**After:** "Of 42 queries showing multiple URLs, **29** are technical variants (`/pricing` vs `/pricing?ref=nav` and trailing-slash duplicates — fix via self-referencing canonicals). **5** are true content overlaps where `/blog/ga4-events-2024` (avg pos 9.4, 38% clicks) splits `/guides/ga4-key-events` (avg pos 7.1, 62% clicks) on `ga4 key events setup`; merge unique FAQs from the 2024 post into `/guides/ga4-key-events` and 301."

**Before:** "Two pages rank for `smart plugs`, so merge them."

**After:** "`/products/smart-plugs` earns 91% of clicks for transactional `smart plugs` (pos 4.2), while `/blog/smart-plugs-energy-cost` earns 88% of clicks on informational `do smart plugs save electricity` (pos 3.1). Different intents — keep both and link the blog post to the product page."
