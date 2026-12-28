---
name: baseline-snapshot
description: Capture a fixed-format Search Console baseline ("moment zero") so later snapshots compare one-to-one. Use when the user asks for a baseline, moment-zero or before snapshot, a benchmark before a launch, redesign, migration or content change, or a standard weekly SEO audit vs the previous 28 days.
---

# Baseline Snapshot

Freeze one standard pack of Search Console numbers, with its parameters, so any later run is a true like-for-like.

## The core rule

**Every snapshot uses the same sections, windows, filters and order, and saves the parameters that produced it.** A baseline with different settings from its follow-up measures the settings change, not the site change.

Workflow: `fix property and settled end date` → `pull the nine sections` → `save numbers and parameters` → `state coverage` → `run Verify`.

## Mechanics

1. **Fix the scope.** Property from `gsc-property-resolution`. Optional `page` filter for a section. `searchType=web` unless the user names another. If no data source is available, run `gsc-setup-check`.
2. **Settled window.** End on the latest final day. Use 28 days for the main window plus the previous 28 days. Rules in `settled-window-and-deltas`. If the scope is thin (under ~100 impressions in 28 days), add a 91-day window and say why.
3. **The nine sections, always in this order.**
   1. Totals: clicks, impressions, CTR, average position (no query/page dimension).
   2. Daily trend: `dimensions=["date"]` for the window.
   3. Top queries: top 50 by clicks and top 50 by impressions, with coverage % (see `totals-vs-top-n-integrity`).
   4. Top pages: top 50 by clicks, with coverage %.
   5. Device: `DESKTOP`, `MOBILE`, `TABLET` share of clicks and impressions.
   6. Country: top 10 countries (ISO alpha-3, e.g. `usa`) plus "other".
   7. Brand share: from `brandedClassification` when the property has it (data from 2026-02-21); else from the brand regex in `branded-vs-nonbranded-split`. Empty classification is "unknown", not 0%.
   8. Search appearance: `dimensions=["searchAppearance"]`. Read with `rich-results-and-search-appearance`.
   9. AI share: `generativeAi` clicks / overall clicks, only for dates from 2026-05-18. Overall already includes it; never add them.
4. **Save the parameters.** Record: snapshot date, property, `startDate`, `endDate`, `searchType`, `dataState`, filters, brand regex, row limits, tool used. Store them in the snapshot file header. If the project has `.search-seo-skills/settings.md`, take the brand regex and filters from it and say so.
5. **Fixed output.** One file per snapshot in `.search-seo-skills/reports/` in the user's project: `<endDate>-baseline-snapshot-<property>.md`, same headings each time. Asking for a baseline is the yes to save it. Follow the `saved-work` skill for how to write it, and say where it is. Where files do not last, give it to the user as a file to download. Tables carry the same columns so a later run diffs line by line.
6. **Later snapshots.** Look in `.search-seo-skills/reports/`, then for an older `baseline_<property>_<endDate>` file in the project. Re-run with the saved parameters, changing only the dates. Report deltas section by section.

## Verify

- All nine sections are present, in order, or marked "not available" with the reason
- Totals came from a request with no query/page dimension
- The end date is a settled day and is written in the file
- Every top-N table shows coverage %
- A parameter block makes the snapshot reproducible

## Do not

- Change windows, filters or the brand regex between baseline and follow-up
- Use today or yesterday as the end date
- Fill an empty `brandedClassification` with 0%
- Add `generativeAi` numbers to overall numbers

## Example transformations

**Before:** "Baseline: 12,300 clicks, top keyword 'example widgets', mostly mobile."

**After:** "Baseline `sc-domain:example.com`, 28 settled days ending 2026-12-16 (snapshot taken 2026-12-20, `searchType=web`, `dataState=final`). Clicks 12,300; impressions 640,000; CTR 1.92%; position 14.6. Top 50 queries cover 44% of clicks. Mobile 68% of clicks. Branded 31%. AI share 6.2%. Parameters saved in the file header."

**Before:** "Compared to the baseline, clicks are up 20%."

**After:** "Follow-up used the saved parameters with new dates (28 days ending 2027-01-27). Clicks +9.8%, not 20%: the earlier figure compared 31 days with 28. Non-branded clicks +14%; branded flat."
