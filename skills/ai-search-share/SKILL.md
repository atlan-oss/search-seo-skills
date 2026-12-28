---
name: ai-search-share
description: Measure how much of a site's Google Search traffic comes from AI Overviews and AI Mode using Search Console's generativeAi scope. Use when the user asks for AI Overview traffic, AI Mode clicks or impressions, AI search share, which pages show in AI answers, or whether AI Overviews caused a CTR drop.
---

# AI Search Share

Report AI Overviews and AI Mode traffic as a share of overall Search traffic, inside the limits of the generativeAi scope.

## The core rule

**AI share = generativeAi ÷ overall, never generativeAi + overall.** The default overall numbers already include generativeAi traffic, so adding the two counts AI traffic twice.

Workflow: `check the date range starts on or after 2026-05-18` → `pull overall and generativeAi with the same dimensions` → `divide per row` → `rank exposed pages` → `pair with CTR change` → `run Verify`.

## Mechanics

1. **Date floor.** generativeAi data starts on 2026-05-18. Clip any window to start on or after that date. Do not compare against a period before it; there is no AI baseline there.
2. **Allowed search types.** The scope supports `web`, `webMultimodal` and `discover` only. Image, video, news and googleNews have no generativeAi data.
3. **Scope limits.** No `query` dimension, no query filters, no `searchAppearance`, no `brandedClassification`, and no average position. Discover has no device split. Do not promise a query list, a brand split or a position for AI traffic.
4. **Matched pairs.** Pull overall and generativeAi with the same `searchType`, date range and dimension set (`date`, `page`, `country` or `device`). Compute per row:
   - `ai_click_share = ai_clicks / overall_clicks`
   - `ai_impression_share = ai_impressions / overall_impressions`
   - `non_ai_clicks = overall_clicks - ai_clicks` (subtract, never add)
5. **Recompute ratios from sums.** CTR = clicks / impressions from period totals. Never average daily shares or daily CTR.
6. **Settled data.** Anchor the end date to settled data (see `settled-window-and-deltas`). Label any preliminary day.
7. **Pages most exposed.** Rank pages by `ai_impression_share` with an impression floor (for example `overall_impressions >= 500` over 28 days). Show absolute AI impressions next to each share so a 90% share on 40 impressions does not top the list.
8. **Pair with CTR change.** For the top exposed pages, compare overall CTR in the current window against an equal-length prior window, both after 2026-05-18. A page with a rising AI share and a falling CTR at stable impressions is a candidate for AI answer click loss. Label it a **Hypothesis**, not a cause.
9. **Query-level follow-up.** For queries on an exposed page, use the overall scope and `striking-distance-and-ctr-bleed` (Band A). Say that those queries are not AI-specific.
10. **No data.** If no GSC tool or export is available, run `gsc-setup-check`.

## Saved work

- **Before pulling data:** if the project folder has `.search-seo-skills/`, use the `saved-work` skill to reuse its settings and compare with the last report.
- **After an answer with numbers from the user's data:** make this the last line, once in a conversation. Ask it too when the data has gaps or you list next steps: "Want me to keep this report and its settings in your project for next time?" Save only on a yes, with `saved-work`. Skip the question where files do not last.

## Verify

- Every window starts on or after 2026-05-18
- AI share is a division of generativeAi by overall from matched pulls; nothing adds the two
- No AI query list, AI position, AI brand split or Discover device split appears
- Exposed pages pass a stated impression floor and show absolute AI impressions
- CTR links to AI exposure are labeled Hypothesis with a named test
- The last line is the question about keeping the report, unless it was already asked or files do not last

## Do not

- Add generativeAi clicks to overall clicks to get "total traffic"
- Compare AI traffic against a pre-2026-05-18 baseline
- Report an "AI position" or claim which queries triggered an AI Overview
- Call a CTR drop "caused by AI Overviews" from share data alone

## Example transformations

**Before:** "You got 42,000 organic clicks plus 6,300 AI Overview clicks, so 48,300 Search clicks total."

**After:** "Overall web clicks were 42,000 for 2026-11-15 to 2026-12-12. That total already includes the 6,300 generativeAi clicks, so AI click share is 6,300 / 42,000 = 15.0% and non-AI clicks are 35,700."

**Before:** "`/guides/budget-template` lost clicks because it ranks for AI Overview queries at position 2."

**After:** "The scope gives no AI queries or positions. What the data shows: `/guides/budget-template` AI impression share rose from 31% to 58% (12,400 AI impressions), and overall CTR fell from 4.1% to 2.6% at flat impressions. Hypothesis: AI answers absorb clicks. Test: track CTR on the queries in its Band A list for 4 more weeks after adding a downloadable template hook."
