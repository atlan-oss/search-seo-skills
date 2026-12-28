---
name: striking-distance-and-ctr-bleed
description: Find striking-distance keyword wins and diagnose low-CTR position 1-3 bleed in Google Search Console. Use when the user asks for low-hanging fruit SEO opportunities, position 8-20 keywords, striking distance queries, or why top-ranking pages have low CTR.
---

# Striking Distance and CTR Bleed

Segment queries into actionable position bands with impression floors instead of averaging site-wide CTR.

## The core rule

**Never evaluate CTR without locking the position band, brand split, and minimum impression floor.** Position 1–3 low CTR signals SERP features, AI Overviews, or weak title hooks; position 11–20 signals striking-distance content/internal-link wins.

Workflow: `pull query + page over ≥28 settled days` → `apply impression floor` → `segment by position band` → `separate branded vs non-branded` → `prescribe band-specific action` → `run Verify`.

## Mechanics

1. **Apply an impression floor first.** Filter out noise below a meaningful threshold (typically `impressions >= 100` over 28–90 days for mid/high-traffic sites, or `>= 20` on low-volume B2B). High-position, 3-impression queries produce fake 0% / 33% CTR swings.
2. **Three diagnostic position bands (non-branded):**
   - **Band A — CTR Bleed (`position <= 3.0`, `CTR < 2.5%` informational or `< 5%` commercial):** Ranking is already won, yet clicks leak to AI Overviews, ads, featured snippets, or uncompelling titles. Fix: tighten title/meta specificity, add FAQ/data tables, or build an interactive tool/template "click trigger".
   - **Band B — Page-1 Quick Wins (`position 4.0–10.0`, high impressions, below-band CTR):** Moving from #8 to #3 yields nonlinear click gains. Fix: refresh H2s, add missing subtopic depth, strengthen internal anchors.
   - **Band C — Striking Distance (`position 10.1–20.0`, or `8–30` for broad discovery):** Page 2 visibility with proven demand. Fix: check if the ranking page actually targets the query directly (or needs a dedicated page/section + internal links).
3. **Separate branded queries before scoring CTR.** Branded #1 queries naturally earn 25–60% CTR and hide non-brand CTR bleed in blended averages.
4. **Compute upside conservatively.** Estimate click potential using realistic band benchmarks (e.g., lifting position 12 → 5 adds ~3–5% CTR on current impressions), not 100% click capture.

## Saved work

- **Before pulling data:** if the project folder has `.search-seo-skills/`, use the `saved-work` skill to reuse its settings and compare with the last report.
- **After an answer with numbers from the user's data:** make this the last line, once in a conversation. Ask it too when the data has gaps or you list next steps: "Want me to keep this report and its settings in your project for next time?" Save only on a yes, with `saved-work`. Skip the question where files do not last.

## Verify

- Queries are filtered by a stated minimum impression floor
- Branded queries are separated from non-branded opportunity lists
- Recommendations differ cleanly between Band A (CTR bleed at pos 1–3), Band B (pos 4–10), and Band C (striking distance pos 11–20)
- Exact `(query, page)` pairs are shown so actions target the ranking URL
- The last line is the question about keeping the report, unless it was already asked or files do not last

## Do not

- Recommend "build backlinks" for a position 1.2 query with 0.8% CTR (that is a SERP-theft / snippet problem, not rank)
- Rank 5-impression queries with 0% CTR at the top of an opportunity report
- Mix branded and non-branded queries when benchmarking expected CTR

## Example transformations

**Before:** "Your average CTR is 1.4% at position 14.2. Improve your titles across the site."

**After:** "Excluding branded queries (`38.2%` CTR) and noise `<100` impressions, opportunities split into two buckets over 90 days: (1) **8 CTR-bleed queries** ranking `pos 1.1–2.4` with `<1.1%` CTR (e.g., `ga4 bounce rate formula`, 14,200 impr, 0.7% CTR — likely zero-click SERP answer; add downloadable calculator/snippet hook), and (2) **14 striking-distance queries** at `pos 11.2–16.8` (31,400 combined impr) lacking dedicated H2 coverage on `/blog/ga4-guide`."

**Before:** "`best crm pricing` has 0% CTR at position 2 — rewrite the title."

**After:** "`best crm pricing` only has 4 total impressions over 28 days (probably localized/personalized checks). Deprioritize `<100`-impression rows and focus on `/pricing` queries with `>=500` impressions first."
