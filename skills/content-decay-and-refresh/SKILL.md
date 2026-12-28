---
name: content-decay-and-refresh
description: Find pages losing clicks against their own peak in Google Search Console, split the loss into position, CTR and demand causes, and decide refresh, consolidate or leave. Use when the user asks which blog posts need a refresh, for a content refresh list, which pages are decaying, or why older articles lose traffic over months.
---

# Content Decay and Refresh

Compare each page to its own best period, find why it lost clicks, and refresh only what can recover.

## The core rule

**Measure decay against each page's own peak and split every lost click into position, CTR, or demand loss before choosing a fix.** A refresh cannot win back clicks that left because fewer people search the topic, so a decay list without a cause split wastes writing time.

Workflow: `pull 16 months of page × date` → `find each page's peak window` → `split loss by query` → `score recoverable clicks` → `decide refresh, consolidate or leave` → `run Verify`.

## Mechanics

1. **Get data first.** If no Search Console tool or export is available, run `gsc-setup-check`. Decay needs the full 16 months. For a sudden step drop on one date (outage, migration, deploy), use `migration-outage-and-decay` instead.
2. **Find the peak.** Pull `["page","date"]`. For each page, compute rolling 91-day click sums and take the best window. Current window = last 91 settled days (`settled-window-and-deltas`). Both windows have 91 days, so weekdays align.
3. **Decay filter.** Keep pages where `current clicks <= 0.7 × peak clicks` and peak clicks >= 100 (lower to 30 on small sites, and say so). Exclude pages whose peak sits in the same season as a known yearly spike unless current is also below the same 91 days last year (shift 364 days).
4. **Split the loss per query.** Pull `["page","query"]` for both windows. For each query of a decayed page:
   - **Position loss:** impression-weighted position worsened by 1.0 or more.
   - **CTR loss:** position within ±1.0, but CTR fell by 20% relative or more (often AI Overviews, new SERP features, or a weaker title).
   - **Demand loss:** position within ±1.0, CTR stable, impressions fell by 20% or more.
   - Anything else (for example, position improved but clicks fell) goes to unexplained.
   - Lost clicks for each query = peak clicks − current clicks; sum them per cause. Report the unexplained remainder (anonymized queries) as its own line.
5. **Check site-wide demand.** If the property's total impressions for the topic fell by a similar share, treat page-level demand loss as a market change, not a page problem.
6. **Score recoverable clicks.** `recoverable = position-loss clicks + 0.5 × CTR-loss clicks`. Demand-loss clicks score 0. Rank pages by recoverable clicks.
7. **Decide the action:**
   - **Refresh:** recoverable >= 50% of the loss, and the page still targets the queries. Update facts, dates, missing subtopics from the query census (`page-copy-and-h1-alignment`), and titles (`title-meta-rewrite`).
   - **Consolidate:** another site URL gained the queries this page lost (`keyword-cannibalization-audit`). 301 the weaker page into the stronger one.
   - **Leave:** loss is mostly demand, or recoverable clicks are below the floor. Note it and move on.
8. **Track.** Record the refresh date `T0`. Compare `[T0+14 .. T0+42]` with the 28 days before `T0`, both settled.

## Saved work

- **Before pulling data:** if the project folder has `.search-seo-skills/`, use the `saved-work` skill to reuse its settings and compare with the last report.
- **After an answer with numbers from the user's data:** make this the last line, once in a conversation. Ask it too when the data has gaps or you list next steps: "Want me to keep this report and its settings in your project for next time?" Save only on a yes, with `saved-work`. Skip the question where files do not last.

## Verify

- Each page is compared with its own peak window of equal length
- Every lost click is assigned to position, CTR, demand, or unexplained
- Demand loss is never counted as recoverable
- Seasonal peaks are checked against the same period last year
- Each page has one decision: refresh, consolidate, or leave
- The last line is the question about keeping the report, unless it was already asked or files do not last

## Do not

- Rank decay by percentage drop alone; a page going from 12 to 4 clicks is noise
- Prescribe a rewrite for a page that lost only demand
- Refresh two pages that compete for the same queries instead of consolidating
- Judge a refresh within 14 days of publishing it

## Example transformations

**Before:** "`/blog/remote-onboarding` lost 64% of its traffic. Rewrite it."

**After:** "`/blog/remote-onboarding`: peak 91 days 4,100 clicks (Mar–May 2025), current 1,480 (−2,620). Split: position loss 1,900 (top 6 queries moved 3.1 → 7.4), CTR loss 300, demand loss 280, unexplained 140. Recoverable = 2,050. Decision: refresh, rank #1 on the list."

**Before:** "Our summer packing checklist decayed 85% since July. Refresh it now."

**After:** "The checklist's peak is May–Jul, a yearly spike. Current 91 days vs the same 91 days last year: −4%, position stable. This is seasonal demand, not decay. Decision: leave; update it in April before the season starts."
