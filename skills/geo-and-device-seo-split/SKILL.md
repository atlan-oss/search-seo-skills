---
name: geo-and-device-seo-split
description: Diagnose mobile vs desktop ranking divergence and country/locale SEO mismatches in Google Search Console. Use when the user asks for device split, mobile vs desktop CTR/position, country SEO performance, or international/hreflang traffic drops.
---

# Geo and Device SEO Split

Surface mobile-vs-desktop SERP divergence and international country/locale cannibalization hidden in blended averages.

## The core rule

**Always check `device` (`MOBILE` vs `DESKTOP`) and `country` (ISO 3166-1 alpha-3) before diagnosing an organic CTR or rank shift.** Blended averages hide mobile-only SERP layout compression and cross-country URL mismatches.

Workflow: `pull device split with clicks, impr, ctr, position` → `pull country split with ISO-3 codes` → `cross-check country × page for locale mismatch` → `isolate device/market-specific fixes` → `run Verify`.

## Mechanics

1. **Exact API casing & codes.** GSC requires uppercase `DESKTOP`, `MOBILE`, `TABLET` for `device` filters, and lowercase **ISO 3166-1 alpha-3** 3-letter codes (`usa`, `gbr`, `ind`, `deu`, `nld`, `jpn`) for `country` filters—never 2-letter codes (`us`, `uk`, `in`).
2. **Mobile vs Desktop divergence check.** Compare CTR and average position between `MOBILE` and `DESKTOP` for the same top pages/queries.
   - *Similar position, much lower mobile CTR* → above-the-fold mobile SERP crowding (ads, AI Overviews, image packs) or truncated mobile titles (>55 chars).
   - *Worse mobile position (>2 ranks lower)* → Core Web Vitals, mobile viewport/interstitials, or missing mobile content parity.
3. **Country × Page locale alignment.** Pull `dimensions=["country", "page"]` on multilingual sites (e.g., `/de/`, `/en/`, `/ar/`). If `usa` or `gbr` users click `/de/` pages—or `deu` users get `/en/`—flag `hreflang` / canonical / young-locale authority gaps rather than blaming copy quality.
4. **Exclude low-volume country tails.** Sort by clicks + impressions and group the top 5–10 markets rather than treating 3-click countries as market trends.

## Saved work

- **Before pulling data:** if the project folder has `.search-seo-skills/`, use the `saved-work` skill to reuse its settings and compare with the last report.
- **After an answer with numbers from the user's data:** make this the last line, once in a conversation. Ask it too when the data has gaps or you list next steps: "Want me to keep this report and its settings in your project for next time?" Save only on a yes, with `saved-work`. Skip the question where files do not last.

## Verify

- Device values use `DESKTOP`/`MOBILE`/`TABLET` and country filters use 3-letter ISO alpha-3 codes (`usa`, `ind`, `deu`)
- Mobile and desktop are compared on **both** position and CTR (not clicks share alone)
- International sites check `country + page` alignment for hreflang or wrong-locale ranking
- Country-level diagnoses separate established markets from newly launched locales
- The last line is the question about keeping the report, unless it was already asked or files do not last

## Do not

- Use 2-letter country codes (`us`, `in`, `de`) in GSC country filters (causes empty/invalid matches)
- Blame site-wide SEO when only `MOBILE` CTR dropped due to SERP layout changes
- Compare a 6-year-old primary-language folder against a 2-month-old translated folder as equal peers

## References

For common ISO 3166-1 alpha-3 country codes and `filterLists` syntax, read `references/REFERENCE.md` on demand.

## Example transformations

**Before:** "Country filter `us` returned 0 rows — you have no US search traffic."

**After:** "GSC requires 3-letter ISO alpha-3 codes (`usa`, not `us`). Querying `country = 'usa'` shows **14,200 clicks** (41% of site total) at 2.8% CTR and avg position 8.4."

**Before:** "Your pricing page CTR dropped from 4.5% to 2.9%."

**After:** "Splitting by `device`, `DESKTOP` position (3.1) and CTR (5.2%) held steady, while `MOBILE` CTR dropped `4.1% -> 2.0%` despite stable position (3.4) — pointing to mobile SERP crowding and a 68-character title getting truncated on mobile."
