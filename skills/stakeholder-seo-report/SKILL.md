---
name: stakeholder-seo-report
description: Write a weekly or monthly Google Search Console SEO report that non-SEO readers understand in one read. Use when the user asks for an SEO report for leadership, a monthly SEO update for a manager or board, a stakeholder summary of organic search, or "what happened in SEO this week".
---

# Stakeholder SEO Report

Turn Search Console data into a short, answer-first report that a non-SEO reader can act on.

## The core rule

**Open with the answer, show 3–5 numbers with settled-window deltas, and give every table a one-line takeaway.** A stakeholder reads the first three lines; a report that opens with a data dump or an unlabeled preliminary dip creates wrong decisions.

Workflow: `confirm audience and period` → `pull settled totals and drivers` → `explain what changed and why` → `assign actions with owners` → `render HTML or doc` → `run Verify`.

## Mechanics

1. **Get data first.** If no Search Console tool or export is available, run `gsc-setup-check`.
2. **Lock the windows.** Use `settled-window-and-deltas`: weekly report = last 7 settled days vs the 7 before; monthly = last 28 settled days vs the 28 before, plus the same 28 days last year (shift 364 days). State both date ranges in the header.
3. **Totals from the right request.** Pull headline clicks and impressions with no `query` or `page` dimension (only `date` or none). Query rows drop anonymized queries, so their sum is lower than the property total.
4. **Pick 3–5 headline numbers, no more.** Default set: non-branded clicks, total clicks, impressions, CTR (`clicks / impressions` from sums), impression-weighted average position. Use `branded-vs-nonbranded-split` for the brand line. Show each as `value · Δ absolute · Δ %`.
5. **AI share, if asked.** The overall numbers already include `generativeAi` traffic. Report AI share as `generativeAi clicks / overall clicks`. Never add the two. Data starts 2026-05-18 and has no query grain or position.
6. **What changed and why: 3 bullets max.** For each, name the driver (top 3 pages or queries by absolute click delta) and the cause type: ranking change, demand change, CTR change, or a dated event (deploy, migration, confirmed Google update from the Search Status Dashboard). Label each cause with its evidence rung: fact, inference, or hypothesis.
7. **Actions with owners.** Each action has one owner role (content, web dev, SEO), a due date, and the metric that will show it worked. Maximum 5 actions.
8. **Label preliminary data.** If the report covers the last 2–3 days, mark those numbers "preliminary (dataState all)" and keep them out of the headline deltas.
9. **Output format.** Default to an HTML page or a doc. Structure: summary (3 lines) → headline numbers → what changed and why → actions → appendix tables. Every table or chart carries a one-line takeaway above it.
10. **Plain words.** Write "people who clicked from Google" once, then "clicks". Define "impressions" and "average position" in one line each in the appendix.

## Saved work

- **Before pulling data:** if the project folder has `.search-seo-skills/`, use the `saved-work` skill to reuse its settings and compare with the last report.
- **After an answer with numbers from the user's data:** make this the last line, once in a conversation. Ask it too when the data has gaps or you list next steps: "Want me to keep this report and its settings in your project for next time?" Save only on a yes, with `saved-work`. Skip the question where files do not last.

## Verify

- The first 3 lines state the result, the main cause, and the top action
- Headline totals come from a request without `query` or `page` dimensions
- Every delta uses equal-length settled windows with stated dates
- No table appears without a takeaway sentence
- Preliminary days are labeled and excluded from headline deltas
- Each action has an owner, a date, and a success metric
- The last line is the question about keeping the report, unless it was already asked or files do not last

## Do not

- Paste raw GSC exports as the report body
- Report sums of query rows as site totals
- Add `generativeAi` numbers to overall numbers
- Explain a drop with a cause you did not check against dated data
- Use SEO jargon (SERP, CTR bleed, cannibalization) in the summary without a plain-English gloss

## Example transformations

**Before:** "Clicks: 41,200 (−6%). Impressions: 1.9M (+3%). CTR 2.2%. See attached query table (1,000 rows)."

**After:** "Summary: Organic clicks fell 6% (−2,600) in the 28 days to Nov 30 vs the prior 28. One page caused 70% of the loss: `/pricing` dropped from position 2.1 to 4.3 after the Nov 12 redesign removed its plan table. Action: web dev restores the table by Dec 8; success = position back under 2.5 by Dec 31."

**Before:** "SEO is down 18% this week — something broke."

**After:** "Settled data runs to Dec 3. Dec 4–5 are preliminary and excluded. Last 7 settled days vs the prior 7: clicks −1.2% (−90), within normal weekly range. No action needed; next check Dec 12."
