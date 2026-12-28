---
name: seo-ppc-overlap
description: Join Search Console queries with paid search keywords to find where organic already ranks well and where ads add reach. Use when the user asks about SEO and PPC overlap, paid vs organic keywords, whether to cut Google Ads spend on keywords they rank for, organic reach on purchase-intent queries, or room for ads.
---

# SEO PPC Overlap

Match organic queries to paid keywords and turn the overlap into test candidates, not spend cuts.

## The core rule

**Organic rank never justifies a blind ad cut; it justifies an incrementality test.** Ads and organic results on the same search page often win more total clicks together than organic wins alone.

Workflow: `pull GSC query data` → `load paid keyword data` → `normalize and join` → `split brand vs non-brand` → `bucket by organic strength` → `propose tests` → `run Verify`.

## Mechanics

1. **Organic side.** `query` dimension, `searchType=web`, 28–90 settled days, same country as the ad campaigns (`country` filter, for example `usa`). Keep clicks, impressions, CTR from sums and impression-weighted position. Anonymized queries are missing, so some paid terms will have no organic row.
2. **Paid side.** Use a Google Ads keyword or search terms export, or a connected ads tool. Prefer search terms (what people typed) over keywords (what you bid on). Keep cost, clicks, conversions and match type. Match the date range and country.
3. **Normalize before the join.** Lowercase, trim, collapse spaces, strip match-type symbols (`+`, `"`, `[ ]`), and remove trailing punctuation. Join on exact normalized text. Report the match rate.
4. **Split brand vs non-brand** with `branded-vs-nonbranded-split`. Brand and non-brand get separate tables.
5. **Bucket each matched term:**
   - **Strong organic** — position `<= 3.0`, non-trivial organic clicks. Candidate for a holdout test of lower bids or paused ads.
   - **Mid organic** — position `3.1–10.0`. Keep ads; review organic page fit.
   - **Weak or absent organic** — position `> 10` or no row. Ads add reach; flag as SEO content gaps if the term has commercial value.
   - **Organic only** — good organic, no paid term. Usually leave as is.
6. **Test, do not cut.** For strong-organic candidates, propose a holdout or geo split test: pause or lower bids for a set of terms or regions, keep a matched control, and measure total clicks and conversions (paid + organic) for at least 2–4 weeks. Name the success metric before the test starts.
7. **Brand caution.** Competitors may bid on the brand. Check the paid tool's auction data before any brand test.
8. **Read-only.** Never change bids, budgets or campaign status. Hand the test plan to the user.
9. **No data.** If no GSC tool or export is available, run `gsc-setup-check`.

## Saved work

- **Before pulling data:** if the project folder has `.search-seo-skills/`, use the `saved-work` skill to reuse its settings and compare with the last report.
- **After an answer with numbers from the user's data:** make this the last line, once in a conversation. Ask it too when the data has gaps or you list next steps: "Want me to keep this report and its settings in your project for next time?" Save only on a yes, with `saved-work`. Skip the question where files do not last.

## Verify

- Both sides cover the same dates and country
- Query text was normalized and the join match rate is stated
- Brand and non-brand appear in separate tables
- Every "reduce spend" item is framed as a holdout test with a control and a metric
- No ad account setting was changed
- The last line is the question about keeping the report, unless it was already asked or files do not last

## Do not

- Recommend pausing ads because organic ranks #1
- Join raw text without normalization and call unmatched terms "no organic"
- Mix brand and non-brand into one savings number
- Treat GSC impressions as search volume when sizing ad reach

## Example transformations

**Before:** "You rank #1.4 for `project budget template`, so stop paying for it and save $3,200 a month."

**After:** "`project budget template` (non-brand) ranks at 1.4 with 1,900 organic clicks; paid spent $3,200 for 410 clicks. Turning off the ad can lower total clicks. Test: pause the term in half of the US regions for 4 weeks and compare total clicks and sign-ups against the control regions."

**Before:** "Only 18% of your paid keywords show up in Search Console, so SEO is missing everything else."

**After:** "After normalization, 41% of paid search terms match a GSC query. Of the rest, many are rare queries that GSC anonymizes. Among the matched non-brand terms, 23 are weak organic (position > 10) with $9,400 spend: those are SEO content gaps where ads now carry the reach."
