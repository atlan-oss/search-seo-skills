---
name: landing-page-value
description: Join Search Console page clicks with GA4 or other analytics landing-page conversions and revenue to rank SEO work by value per organic click. Use when the user asks which organic pages make money, value or revenue per SEO click, conversions from organic landing pages, combining GSC with GA4, or which SEO pages to prioritize by business value.
---

# Landing Page Value

Attach conversion value to organic landing pages so SEO priorities follow value, not click count.

## The core rule

**Rank SEO opportunities by value per organic click, not by clicks.** A page with fewer clicks but high conversion value can be worth more work than a high-traffic page that converts nobody.

Workflow: `pull GSC page clicks` → `pull analytics organic landing-page conversions` → `normalize URLs and join` → `compute value per click` → `rank opportunities` → `run Verify`.

## Mechanics

1. **GSC side.** `page` dimension, `searchType=web`, 28–90 settled days (see `settled-window-and-deltas`). Note `aggregationType=byPage`: page impressions can sum above property totals.
2. **Analytics side.** GA4 (or other analytics) landing page, filtered to organic Google traffic (for example source / medium `google / organic`), same dates and time zone. Pull sessions, key events (conversions) and revenue or assigned conversion value.
3. **Normalize URLs before the join.** Lowercase the host, drop protocol differences, apply one trailing-slash rule, strip tracking parameters (`utm_*`, `gclid`, `fbclid`) and fragments. GA4 landing pages are often paths only: add the host back. Report the match rate and the top unmatched URLs.
4. **Clicks are not sessions.** GSC clicks and GA4 sessions differ because of consent banners, ad blockers, attribution rules, bots, and redirects. Expect a gap. Show the `sessions / clicks` ratio per page and flag pages outside a plausible band (for example below 0.5 or above 1.2) as tracking issues, not SEO findings.
5. **Value per organic click.** `value_per_click = organic_conversion_value / gsc_clicks`. Also show `conversions / gsc_clicks`. Use GSC clicks as the denominator so the metric links to search work. Require a floor (for example `>= 100` clicks and `>= 5` conversions) before ranking.
6. **Rank opportunities.** `opportunity_value = added_clicks_estimate × value_per_click`. Get `added_clicks_estimate` from `striking-distance-and-ctr-bleed`; do not invent a new opportunity method here.
7. **Label confidence.** Attribution in analytics is a model, so value per click is an estimate. Say which attribution model the analytics tool used.
8. **No data.** If no GSC tool or export is available, run `gsc-setup-check`. If no analytics data is available, ask the user for a landing-page export.

## Saved work

- **Before pulling data:** if the project folder has `.search-seo-skills/`, use the `saved-work` skill to reuse its settings and compare with the last report.
- **After an answer with numbers from the user's data:** make this the last line, once in a conversation. Ask it too when the data has gaps or you list next steps: "Want me to keep this report and its settings in your project for next time?" Save only on a yes, with `saved-work`. Skip the question where files do not last.

## Verify

- Both sources cover the same dates and time zone
- URLs were normalized and the join match rate is stated
- The output explains that GSC clicks are not analytics sessions
- Value per click uses GSC clicks as the denominator and passes a stated floor
- The opportunity list is ranked by estimated value, not clicks
- The last line is the question about keeping the report, unless it was already asked or files do not last

## Do not

- Treat GA4 sessions as GSC clicks or the reverse
- Join raw URLs and drop pages that differ only by slash or parameters
- Rank a page by value per click from 2 conversions
- Rebuild striking-distance logic instead of pointing to `striking-distance-and-ctr-bleed`

## Example transformations

**Before:** "`/blog/what-is-a-budget` is your top SEO page with 18,000 clicks. Prioritize it."

**After:** "`/blog/what-is-a-budget` has 18,000 clicks and $410 of organic conversion value ($0.02 per click). `/templates/team-budget` has 1,300 clicks and $5,850 ($4.50 per click). Its striking-distance upside is about 600 added clicks, worth about $2,700. Prioritize the template page."

**Before:** "GA4 shows 30% fewer sessions than Search Console clicks, so GA4 is broken."

**After:** "A gap is expected: consent, ad blockers and attribution all reduce sessions. The site-wide `sessions / clicks` ratio is 0.70. Two pages sit at 0.15, which points to a redirect that drops the landing page. Check those two before using their value numbers."
