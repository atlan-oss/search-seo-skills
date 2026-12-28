---
name: international-and-hreflang
description: Compare language and country versions of the same page in Google Search Console and find hreflang leaks, wrong-country rankings and canonical conflicts across locales. Use when the user asks to compare /en/ vs /ar/ versions, why the wrong language URL shows in a country, whether hreflang works, or which locale Google picked as canonical.
---

# International and Hreflang

Compare locale versions of one page as a set, and find where the wrong version gets the impressions.

## The core rule

**Judge a language version by the country it serves, not by its total traffic.** A locale URL with many impressions from the wrong country is an hreflang or canonical leak, not a success.

Workflow: `map locale versions of each page` → `pull country × page` → `find wrong-country impressions` → `inspect canonicals` → `map leaks to fixes` → `run Verify`.

## Mechanics

1. **Start from the basic split.** For a plain device or country split, use `geo-and-device-seo-split`. This skill goes deeper: it compares versions of the same page. If no GSC data is available, run `gsc-setup-check`.
2. **Map the version set.** Group URLs that are the same page in different locales, for example `/en/pricing/`, `/ar/pricing/`, `/de/pricing/`. Write the target country or language for each version. Use folder, subdomain or ccTLD patterns; with several properties, pull each one.
3. **Pull country × page.** Request dimensions `country` and `page` over at least 28 settled days. Country codes are lowercase ISO 3166-1 alpha-3 (`usa`, `sau`, `are`, `deu`), never 2-letter codes. Filter `page` with `includingRegex` for the version set.
4. **Compare versions side by side.** Per version: clicks, impressions, CTR (from sums), impression-weighted position, in its target countries and outside them.
5. **Flag leaks.** A leak is a (country, page) pair where the version that does not fit that country gets impressions and a fitting version exists. Example: `sau` impressions on `/en/pricing/` while `/ar/pricing/` exists. Report the leak share: wrong-version impressions / all impressions for the version set in that country. Ignore countries below a stated impression floor (for example 100).
6. **Inspect canonicals.** Run the URL Inspection API on each version of the top leaking pages. Compare `googleCanonical` with `userCanonical`. If Google picked another language version as canonical, the versions are too similar or canonical tags point across languages. Each language version should name itself as canonical.
7. **Map leaks to fixes:**
   - Wrong version ranks, canonicals correct → missing or non-reciprocal hreflang, or no `x-default`.
   - `googleCanonical` is another language → translate fully, and set self-referencing canonicals.
   - Target version "Crawled - currently not indexed" → weak or thin locale page; add internal links from that locale.
8. **Account for age.** A locale launched 2 months ago is not a fair peer to a 5-year-old one. State each version's launch date when known.

## Saved work

- **Before pulling data:** if the project folder has `.search-seo-skills/`, use the `saved-work` skill to reuse its settings and compare with the last report.
- **After an answer with numbers from the user's data:** make this the last line, once in a conversation. Ask it too when the data has gaps or you list next steps: "Want me to keep this report and its settings in your project for next time?" Save only on a yes, with `saved-work`. Skip the question where files do not last.

## Verify

- Each page's locale versions are mapped with their target countries
- Country codes are lowercase ISO alpha-3
- Leak share is computed per country above a stated impression floor
- `googleCanonical` vs `userCanonical` was checked for the top leaking versions
- Each leak maps to one fix type
- The last line is the question about keeping the report, unless it was already asked or files do not last

## Do not

- Use 2-letter country codes in filters
- Call the English page "the winner" because it has the most total impressions
- Point canonical tags from one language version to another
- Read a leak from a country with 12 impressions as a pattern

## Example transformations

**Before:** "/en/pricing/ beats /ar/pricing/ with 9,400 vs 1,100 impressions, so focus on English."

**After:** "In `sau` and `are`, /en/pricing/ gets 3,800 impressions and /ar/pricing/ gets 1,100, a 78% leak share. URL Inspection shows /ar/pricing/ has `googleCanonical` = /en/pricing/. Google treats the Arabic page as a duplicate. Fix the canonical to self-reference and check the translation is complete."

**Before:** "Hreflang is set up, so the German traffic drop is something else."

**After:** "`deu` impressions on /de/ pages fell 30%, while `deu` impressions on /en/ pages rose by the same amount. Both versions have self-canonicals. The /en/ pages list hreflang for `de`, but the /de/ pages do not link back. Make the hreflang tags reciprocal."
