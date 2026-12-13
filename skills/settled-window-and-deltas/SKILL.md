---
name: settled-window-and-deltas
description: Anchor Google Search Console reporting and period-over-period comparisons to settled search data. Use when the user asks for GSC daily trends, weekly/monthly totals, latest available day, or why clicks or impressions dropped in recent days.
---

# Settled Window and Deltas

Anchor every Search Console comparison to the latest finalized day and exclude preliminary lag.

## The core rule

**Never treat Google Search Console's trailing 2–3 days as a traffic drop.** GSC finalizes impressions, clicks, and position with a 2–3 day processing lag; anchor every period-over-period comparison to the newest settled date and match day counts and weekdays.

Workflow: `probe latest settled date` → `match equal-N weekday-aligned windows` → `compute absolute + relative deltas` → `separate preliminary fresh-data checks` → `run Verify`.

## Mechanics

1. **Discover the settled frontier first.** Pull daily `date` rows for the last 7–10 days (`dataState="final"` when available). Set `end_date` to the latest date with finalized full-day counts—do not hardcode `yesterday`.
2. **Equal-N weekday alignment.** Compare `[end - N + 1 .. end]` against `[end - 2N + 1 .. end - N]`, keeping `N` a multiple of 7 (`7`, `14`, `28`, `84`, `91`) for WoW/MoM/QoQ comparisons so weekend/weekday search patterns match.
3. **YoY calendar matching.** For year-over-year checks (e.g., 28 days vs same 28 days last year), shift by `364` days (`52 weeks`) rather than `365` when comparing weekday-sensitive B2B or ecommerce demand, or state the calendar-date alignment explicitly.
4. **Fresh/preliminary data isolation.** Only use `dataState="all"` (preliminary data) when monitoring a sudden outage, deploy, or security flag today/yesterday, and label every preliminary number as **unsettled**.
5. **Dual-delta reporting.** Report clicks, impressions, CTR (`clicks / impressions`, recomputed from period totals), and impression-weighted average position together—never average daily CTRs or positions unweighted.

## Verify

- Latest settled date was verified rather than assuming `yesterday` is complete
- Current and baseline windows have identical day counts and aligned weekday composition
- CTR and average position deltas are recomputed from period sums / impression weights
- Any trailing preliminary (`dataState="all"`) day is explicitly labeled unsettled

## Do not

- Raise an SEO outage alarm from an unsettled trailing 48-hour dip
- Average daily `ctr` percentages across 28 days instead of dividing `total_clicks / total_impressions`
- Compare a 28-day window against a 30-day or 31-day calendar month raw total

## Example transformations

**Before:** "Clicks crashed 62% on Nov 12 (from 1,800 to 680) — check for a Google penalty."

**After:** "Nov 12 is still inside GSC's 48-hour preliminary lag window. Settled daily data runs through Nov 10 (1,840 clicks). Comparing the latest 14 settled days (Oct 28–Nov 10: 24,100 clicks) vs prior 14 days (Oct 14–27: 23,650 clicks), clicks are **+1.9% (+450)**. Re-check Nov 12 once finalized."

**Before:** "Average CTR improved from 2.4% to 2.9% across the 7 daily rows."

**After:** "Recomputed from weekly sums (`1,920 clicks / 76,800 impressions`), period CTR moved from 2.48% to **2.50%** (+0.02 pp). The unweighted daily average over-counted low-volume weekend days."
