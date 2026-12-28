---
name: rich-results-and-search-appearance
description: Audit Google Search Console rich results, searchAppearance types, and Discover/Video/News surfaces without double-counting. Use when the user asks about rich snippets, product/review schema impact, searchAppearance mix, or Google Discover traffic.
---

# Rich Results and Search Appearance

Never sum `searchAppearance` rows to get site totals, and keep Discover/News/Video isolated from Web Search.

## The core rule

**One Google Search impression can carry multiple `searchAppearance` tags — never sum `searchAppearance` rows as total impressions or clicks.** Always fetch unsegmented `type="web"` totals separately, and query `discover`, `news`, `image`, and `video` as explicit search types.

Workflow: `pull unsegmented Web totals` → `slice searchAppearance separately (no summing)` → `check specific schema types (RICHCARD, PRODUCT_SNIPPETS, etc.)` → `query Discover/Video/News separately` → `run Verify`.

## Mechanics

1. **The `searchAppearance` double-counting rule.** A single search result can simultaneously qualify as `MOBILE_FRIENDLY`, `RICHCARD`, and `VIDEO`. Summing rows across `dimensions=["searchAppearance"]` overcounts total impressions/clicks. Always report each appearance as `% of unsegmented Web clicks/impressions`.
2. **Schema coverage & CTR lift.** Slice `dimensions=["page", "searchAppearance"]` (or filter by appearance like `PRODUCT_SNIPPETS`, `REVIEW_SNIPPET`, `FAQ_RICH_RESULT`, `RICHCARD`) to check which templates already earn rich results and compare their CTR against plain blue-link pages of the same template.
3. **Diagnosing appearance-driven spikes/drops.** When CTR jumps or drops suddenly without rank changes, pull `dimensions=["date", "searchAppearance"]` over ±14 days around the inflection date to spot rich-result gain/loss (e.g., FAQ/Review snippet deprecation or Merchant listing gain).
4. **Isolate Discover, Image, Video, and News.** Never infer Google Discover traffic from GA4 `Direct` or Android referrals. Query GSC explicitly with `search_type="discover"`, `"video"`, `"image"`, or `"news"` (note: Discover does not support `query` dimension).

## Saved work

- **Before pulling data:** if the project folder has `.search-seo-skills/`, use the `saved-work` skill to reuse its settings and compare with the last report.
- **After an answer with numbers from the user's data:** make this the last line, once in a conversation. Ask it too when the data has gaps or you list next steps: "Want me to keep this report and its settings in your project for next time?" Save only on a yes, with `saved-work`. Skip the question where files do not last.

## Verify

- `searchAppearance` rows are never summed into a combined "total impressions" or "total clicks"
- Rich-result shares are expressed relative to unsegmented `type="web"` site/page totals
- Discover, Video, Image, and News are queried via explicit `search_type` rather than inferred from Web Search or GA4
- Any `searchAppearance` compatibility limits (e.g., Discover has no `query` dimension) are respected
- The last line is the question about keeping the report, unless it was already asked or files do not last

## Do not

- Add `RICHCARD` + `PRODUCT_SNIPPETS` + `AMP_BLUE_LINK` clicks together
- Assume Product or Review schema is working site-wide without checking `page + searchAppearance` eligibility on PDP templates
- Infer Google Discover surges from GA4 `Direct` mobile spikes

## References

For valid GSC `searchAppearance` values and `search_type` constraints, read `references/REFERENCE.md` on demand.

## Example transformations

**Before:** "Rich results generated 48,000 impressions (120% of your 40,000 site impressions)!"

**After:** "Against **40,000 unsegmented Web impressions**, `PRODUCT_SNIPPETS` appeared on 26,000 impressions (`65%` coverage, 3.8% CTR) and `REVIEW_SNIPPET` on 19,000 (`47.5%` coverage, 4.4% CTR). The remaining 14,000 PDP impressions have no structured-data appearance (2.1% CTR), indicating missing or invalid schema on those URLs."

**Before:** "Discover traffic spiked on Nov 5 based on Android Direct visits in GA4."

**After:** "Querying GSC explicitly with `search_type="discover"` (`dimensions=["date", "page"]`) confirms `/blog/ai-bench` received 18,400 Discover clicks on Nov 5–6, while Web Search remained flat."
