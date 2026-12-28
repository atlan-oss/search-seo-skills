---
name: page-copy-and-h1-alignment
description: Audit all ranking queries for a page before rewriting H1s, meta titles, or FAQs in Google Search Console. Use when the user asks which queries drive a page, wants to rewrite a title/H1 from real search demand, add FAQ topics, or measure title-change risk.
---

# Page Copy and H1 Alignment

Inspect every query driving a page's clicks before touching its H1 or title tag.

## The core rule

**Never rewrite a page's `<title>` or `<h1>` around one head term without auditing all existing click-driving queries on that URL.** Dropping a secondary keyword from the title/H1 can erase most of a page's current organic traffic.

Workflow: `pull all queries for exact target page` → `rank by clicks & impressions` → `separate core anchor vs secondary/FAQ demand` → `snapshot pre-edit baseline` → `run Verify`.

## Mechanics

1. **Full-page query census.** Filter `page` (`equals` canonical URL, or `contains` slug if variants exist) with `dimensions=["query"]` over 90 settled days and `row_limit >= 1000`.
2. **Protect existing click drivers (`>=80%` cumulative clicks).** Identify the minimal set of query terms accounting for 80% of the page's current clicks. Your new `<title>` and `<h1>` must preserve those core lexical modifiers.
3. **Mine H2 & FAQ expansion from high-impression, low-CTR secondary queries.**
   - Queries with high impressions + question modifiers (`how`, `why`, `vs`, `error`, `pricing`, `checklist`) that don't fit cleanly in the H1 become dedicated **H2 subsections or FAQ entries**.
   - Avoid stuffing 5 unrelated keywords into the `<title>`.
4. **Pre/post title-edit guard.** Before shipping a title/H1 change, save the exact 28-day/90-day query baseline (`clicks`, `impressions`, `ctr`, `position`) ending on the edit date (`T0`). Re-diff `[T0+3 .. T0+30]` vs `[T0-28 .. T0-1]` at the query level to catch unintended keyword losses early.

## Saved work

- **Before pulling data:** if the project folder has `.search-seo-skills/`, use the `saved-work` skill to reuse its settings and compare with the last report.
- **After an answer with numbers from the user's data:** make this the last line, once in a conversation. Ask it too when the data has gaps or you list next steps: "Want me to keep this report and its settings in your project for next time?" Save only on a yes, with `saved-work`. Skip the question where files do not last.

## Verify

- Exact target URL's full query list (not site-wide averages) was pulled over ≥28–90 days
- Existing top click-driving terms (covering ≥80% of current clicks) are explicitly preserved in the proposed title/H1
- Secondary/question queries are routed to H2/FAQ sections rather than title stuffing
- Pre-edit baseline metrics are recorded if an edit is about to ship
- The last line is the question about keeping the report, unless it was already asked or files do not last

## Do not

- Rewrite a page's H1/title from memory or keyword-tool volume without checking what GSC already credits that URL for
- Optimize solely for impressions while deleting high-converting click modifiers
- Evaluate a title change within 48 hours of deployment

## Example transformations

**Before:** "Change `/collections/meals` H1 to `Healthy Meal Delivery` because it has high search volume."

**After:** "90-day GSC queries for `/collections/meals` show `ready to heat meals` (1,120 clicks, pos 2.8) and `fresh weekly meal prep` (640 clicks, pos 4.1) drive 76% of clicks, while `healthy meal delivery` sits at pos 19 with 0 clicks. Keep `Fresh Weekly Ready-to-Heat Meals` in the H1/title and add an H2 covering healthy macro-balanced delivery."

**Before:** "Rewrite the title of page `/guide/assessment` around `assessment template`."

**After:** "Top 3 queries (`assessment sheet download`: 410 clicks; `risk assessment checklist`: 290 clicks; `assessment template`: 180 clicks) show `checklist` and `sheet` drive 79% of traffic. Proposed title: `Assessment Sheet & Checklist Templates (Free Download)` — preserves existing winners while capturing `template`."
