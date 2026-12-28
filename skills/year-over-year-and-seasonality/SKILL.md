---
name: year-over-year-and-seasonality
description: Compare Search Console performance across current period, previous period and same period last year, and separate seasonality from real change. Use when the user asks for year-over-year, YoY, last 90 days vs previous 90 vs last year, seasonal trends, whether a dip is seasonal, holiday effects, or YoY by page type.
---

# Year-over-Year and Seasonality

Read a change against both the previous period and last year before you call it real.

## The core rule

**Call a change real only when it shows against both the previous period and the same period last year.** A previous-period delta alone mixes seasonality with real change; a YoY delta alone mixes a year of site changes with demand shifts.

Workflow: `fix settled end date` → `pull three periods` → `align weekdays and move events` → `classify the change` → `run Verify`.

## Mechanics

1. **Three periods, equal length.** Current `C`, previous period `P` (the N days before `C`), same period last year `L` (`C` shifted back 364 days). Use N = 28, 91 or another multiple of 7. Settled end date, weekday alignment and ratio rules come from `settled-window-and-deltas`; do not restate them. If no data source is available, run `gsc-setup-check`.
2. **Check the 16-month limit.** `L` needs data from 364 + N days ago. With N = 91, the oldest day is ~455 days back, inside 16 months. With N > ~120, `L` falls outside retention. Say so and use an archive from `data-export-and-archive` if one exists.
3. **Read the two deltas together.**
   - `C vs P` down, `C vs L` flat or up: seasonal. Last year moved the same way.
   - `C vs P` down, `C vs L` down: real decline. Confirm with `traffic-drop-triage`.
   - `C vs P` flat, `C vs L` down: an older decline already in place. Find its date in the daily trend.
   - Also compute last year's own swing, `L vs L-prev` (the N days before `L`). If `C vs P` ≈ `L vs L-prev`, the move is seasonal.
4. **Seasonal peaks.** Pull 16 months of `dimensions=["date"]`, aggregate to ISO weeks, and mark the top and bottom 4 weeks. Name them in the report so the user knows when to expect them.
5. **Events that move between years.** Easter, Ramadan, Diwali, Lunar New Year, Thanksgiving week, Black Friday and school terms change dates. For these, align on the event date, not the 364-day shift, and state the alignment used.
6. **Separate demand from rank.** If impressions moved with last year's pattern while average position held, it is demand. If position moved, it is rank. Use non-branded rows for this test (see `branded-vs-nonbranded-split`).
7. **Per page type when asked.** Run the three periods per template from `page-type-url-segmentation`. Report a template only if its `L` has data (pages that did not exist last year have no YoY).
8. **Structure changes.** URL moves, new sections or property changes between `L` and `C` break YoY at page grain. Compare at property or template grain, or map old URLs to new.

## Saved work

- **Before pulling data:** if the project folder has `.search-seo-skills/`, use the `saved-work` skill to reuse its settings and compare with the last report.
- **After an answer with numbers from the user's data:** make this the last line, once in a conversation. Ask it too when the data has gaps or you list next steps: "Want me to keep this report and its settings in your project for next time?" Save only on a yes, with `saved-work`. Skip the question where files do not last.

## Verify

- `C`, `P` and `L` have equal length and the dates are written out
- `L` lies inside 16 months, or the report names the archive used
- Moving holidays were aligned on the event, with the method stated
- Every "real change" claim shows a move against both `P` and `L`
- Page-type rows without last-year data are marked "no YoY", not 0%
- The last line is the question about keeping the report, unless it was already asked or files do not last

## Do not

- Call a drop real from `C vs P` alone in a seasonal business
- Use a 365-day shift for weekday-sensitive data
- Compare Black Friday week to a non-sale week because of a fixed date shift
- Report YoY for a URL that did not exist last year

## Example transformations

**Before:** "Clicks fell 18% vs the previous 91 days. Rankings are slipping."

**After:** "`C` (91 days to 2026-12-16) vs `P`: clicks −18%. `C` vs `L`: +4%. Last year fell 21% over the same stretch. This is the normal autumn dip, not a ranking loss. Average position held at 9.8."

**Before:** "Easter week was down 35% year over year for the recipe section."

**After:** "Easter fell 3 weeks earlier last year, so the 364-day shift compared Easter week with a normal week. Aligned on Easter Sunday, the recipe section is −3% YoY, within normal weekly variation."
