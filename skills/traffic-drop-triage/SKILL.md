---
name: traffic-drop-triage
description: Run a fixed decision tree to find why Search Console clicks or impressions dropped, from data lag to Google updates to AI Overviews. Use when the user says traffic dropped, organic clicks fell, impressions crashed, SEO traffic is down, asks if a Google update hit the site, or why clicks fell while rankings held.
---

# Traffic Drop Triage

Walk the drop down a fixed tree, cheapest cause first, and stop where the evidence lands.

## The core rule

**Rule out data and measurement causes before you diagnose any search cause.** Most "drops" are lag, a property change or a wrong comparison, and a ranking story built on those wastes the team's week.

Workflow: `confirm the drop on settled data` → `walk the eight steps in order` → `stop at the first step that explains the size of the drop` → `hand off by name` → `run Verify`.

## Mechanics

1. **Data lag.** Is the drop only in the last 2–3 days? Re-run on settled data with `settled-window-and-deltas`. If it disappears, stop. If no data source is available, run `gsc-setup-check`.
2. **Tracking or property change.** Is the query on the same property, `searchType` and filters as before? Did a host, protocol or URL-prefix change? Check with `gsc-property-resolution`. Analytics tools (not GSC) can drop from tag changes while GSC holds; if GSC clicks held, the issue is analytics, not search.
3. **Scope: sitewide, section or single page.** Pull `page` rows for both windows and group by template (`page-type-url-segmentation`). Find which bucket holds most of the lost clicks.
   - Single page or section went to ~0 on one date: outage, redirect, `noindex` or migration. Hand off to `migration-outage-and-decay`.
4. **Query set.** Split brand vs non-brand with `branded-vs-nonbranded-split`. Brand down only: demand or reputation, not SEO. Non-brand down: continue. Check whether a few queries hold most of the loss.
5. **Device and country.** Split with `geo-and-device-seo-split`. A drop on one device or one country points to a template, speed or hreflang issue there.
6. **Google ranking update.** Find the first day of the drop in daily rows. Compare it with confirmed updates on the Google Search Status Dashboard (start and end dates). A match plus a position drop across many queries supports an update. A date match alone is not proof.
7. **Seasonality.** Compare with the same period last year using `year-over-year-and-seasonality`. If last year fell the same way, stop.
8. **SERP or AI Overview change.** Impressions held, average position held, CTR fell: the result page changed. Check the `generativeAi` share (data from 2026-05-18; overall already includes it) and `searchAppearance` mix (`rich-results-and-search-appearance`). For top-3 rows with low CTR, use `striking-distance-and-ctr-bleed`.
9. **Size the explanation.** For each cause found, state how many of the lost clicks it explains. Keep walking until the named causes cover most of the loss, or say what share remains unexplained.

## Saved work

- **Before pulling data:** if the project folder has `.search-seo-skills/`, use the `saved-work` skill to reuse its settings and compare with the last report.
- **After an answer with numbers from the user's data:** make this the last line, once in a conversation. Ask it too when the data has gaps or you list next steps: "Want me to keep this report and its settings in your project for next time?" Save only on a yes, with `saved-work`. Skip the question where files do not last.

## Verify

- The drop was confirmed on settled, equal-length, weekday-aligned windows
- Property, `searchType` and filters matched between the two windows
- The lost clicks were located by template, query set, device and country
- Any update claim names the dashboard dates and shows a position change
- The report states how much of the loss each cause explains
- The last line is the question about keeping the report, unless it was already asked or files do not last

## Do not

- Blame a Google update from the date alone
- Call a brand-only decline an SEO problem
- Treat a CTR drop with steady position as a ranking loss
- Skip steps 1–2 because the drop "looks real"

## Example transformations

**Before:** "Clicks dropped 30% this week. It must be the Google core update."

**After:** "On settled data (7 days to 2026-12-16 vs prior 7) clicks fell 12%, not 30%; the last 2 days were preliminary. 80% of the loss sits in `/guides/` on mobile, non-brand. The drop starts 2026-12-09, two days after a deploy and before the update listed on the Search Status Dashboard. Hand off to `migration-outage-and-decay` for `/guides/`."

**Before:** "Rankings must have fallen; clicks are down 22% on our top pages."

**After:** "Impressions −1%, average position 2.4 → 2.3, CTR 18% → 14%. Rankings held. The `generativeAi` share of impressions on these pages rose from 9% to 17%. This is a result-page change, not a ranking loss."
