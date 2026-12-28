---
name: branded-vs-nonbranded-split
description: Separate branded demand from non-branded organic SEO growth in Google Search Console. Use when the user asks to split branded vs non-branded traffic, exclude brand queries, measure generic SEO growth, or check Reference vs Destination share.
---

# Branded vs Non-Branded Split

Isolate brand demand from generic category rankings using native `brandedClassification` or typo-aware rules.

## The core rule

**Never call site-wide organic growth "SEO success" without splitting branded from non-branded clicks, and never treat omitted `brandedClassification` rows as `0%` branded.** Rising brand searches frequently mask collapsing non-branded rankings.

Workflow: `check native brandedClassification eligibility` → `handle empty/unknown caveat honestly` → `fall back to typo-inclusive regex if ineligible` → `compare brand vs non-brand trends separately` → `run Verify`.

## Mechanics

1. **Try native `brandedClassification` first.** Query `dimensions=["brandedClassification"]` (available from `2026-02-21` onward on eligible top-level properties). It returns `BRANDED` and `NON_BRANDED` without regex maintenance and catches misspellings and embedded brand phrases.
2. **Zero rows is NOT `0%` branded.** Smaller or path-filtered properties omit `brandedClassification` rows entirely. If `brandedClassification` returns 0 rows, report branded share as **UNKNOWN** under the native classifier and switch to the fallback—never claim "0% branded traffic".
3. **Typo-inclusive fallback regex.** When using `query` filtering (`excludingRegex` / `notContains`), build a brand regex covering: (a) core brand name, (b) domain string (`example.com`, `examplecom`), (c) spaced/hyphenated variants (`all-inkl` vs `all inkl` vs `all link`), and (d) common 1-char typos. Label fallback totals as **estimates**.
4. **Watch the `query` filter limit.** GSC's top-N `query` export truncates long-tail queries and drops anonymized queries. When summing fallback `query` rows, compare against unsegmented site totals to disclose the unattributed tail.

## Saved work

- **Before pulling data:** if the project folder has `.search-seo-skills/`, use the `saved-work` skill to reuse its settings and compare with the last report.
- **After an answer with numbers from the user's data:** make this the last line, once in a conversation. Ask it too when the data has gaps or you list next steps: "Want me to keep this report and its settings in your project for next time?" Save only on a yes, with `saved-work`. Skip the question where files do not last.

## Verify

- Branded and non-branded clicks, impressions, and CTR are reported as separate lines
- Native `brandedClassification` empty results are never reported as 0% branded
- Fallback regex includes domain, spacing/hyphen, and common typo variants (and labels results as estimates)
- Unsegmented site total vs summed query total gap (anonymized/row-cap tail) is stated when using query fallback
- The last line is the question about keeping the report, unless it was already asked or files do not last

## Do not

- Report `0%` branded traffic when `brandedClassification` returns empty rows
- Filter only exact `"BrandName"` and miss `"brandname.com"` or `"brand name"` typos in non-brand exclusions
- Combine `brandedClassification` dimension/filter with a `query` filter in the same GSC API call (unsupported)

## References

For exact `brandedClassification` API constraints and fallback filter syntax, read `references/REFERENCE.md` on demand.

## Example transformations

**Before:** "Your organic clicks grew +14% MoM — SEO optimizations are paying off!"

**After:** "Splitting via `brandedClassification`, total clicks rose +14%, **but** `BRANDED` clicks surged +38% (4,100 → 5,660) while `NON_BRANDED` clicks fell **-9%** (3,900 → 3,550). Non-brand organic visibility declined despite higher total clicks."

**Before:** "`brandedClassification` returned no rows, so 100% of your site traffic is non-branded."

**After:** "`brandedClassification` returned 0 rows (property is below native classifier eligibility threshold). Native branded share is unknown; approximating via `query` regex `(acme|acme\.io|acmee)` yields ~31% branded clicks across top 5,000 queries (covering 84% of sitewide clicks)."
