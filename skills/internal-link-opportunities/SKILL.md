---
name: internal-link-opportunities
description: Find internal link opportunities from Google Search Console query × page data, proposing source page, target page and anchor text from real queries. Use when the user asks where to add internal links, which pages should link to a page stuck on page 2, for anchor text ideas from GSC, or how to pass authority to pages ranking 5–20.
---

# Internal Link Opportunities

Link from the page Google already trusts on a topic to the page that is close to ranking, using anchors people search.

## The core rule

**Propose a link only when the source page is the site's proven authority on the topic, the target ranks 5–20 for the anchor query, and that anchor points to one URL across the site.** Links from unrelated pages, or the same anchor pointed at two URLs, add noise or create cannibalization.

Workflow: `pull query × page` → `find targets at position 5–20` → `find the topic authority page` → `pick anchors from real queries` → `check existing links and caps` → `run Verify`.

## Mechanics

1. **Get data first.** If no Search Console tool or export is available, run `gsc-setup-check`. GSC has no internal link data, so check existing links with a site crawl export or by reading the source page HTML.
2. **Pull query × page.** Use `["query","page"]` over the last 90 settled days, `rowLimit` 25,000 with `startRow` pagination. Exclude branded queries (`branded-vs-nonbranded-split`).
3. **Targets.** A target pair is `(query, page)` with impression-weighted position 5.0–20.0 and at least 100 impressions (30 on small sites, stated). Group target queries into topics by shared head term.
4. **Source = topic authority.** For each topic, the source is a different site URL that has the most clicks across the topic's queries and a position of 5.0 or better on at least one of them. Exclude sources whose URL Inspection `coverageState` is not "Submitted and indexed" or whose `googleCanonical` differs from the URL.
5. **Anchor text from real queries.** Use the target's own query (or a close natural variant) with the most impressions at position 5–20. Never use a generic anchor ("click here", "learn more").
6. **No cannibalizing anchors.** An anchor query must point to one URL site-wide. Reject an anchor if another URL (including the source) ranks better than the target for that query, or already receives that anchor. In that case run `keyword-cannibalization-audit` first.
7. **Caps.** At most 3 new links per source page per batch, and at most 5 new source pages per target. Place each link in body copy near related text, not in footers or sidebars.
8. **Rank proposals.** Score = target impressions for the anchor query × CTR gap to position 3 (use `striking-distance-and-ctr-bleed` benchmarks). Output a table: source URL → target URL → anchor text → anchor query, position, impressions → score.
9. **Measure.** Record ship date `T0`. Compare target position and clicks for the anchor queries over `[T0+14 .. T0+42]` vs the 28 settled days before `T0`.

## Saved work

- **Before pulling data:** if the project folder has `.search-seo-skills/`, use the `saved-work` skill to reuse its settings and compare with the last report.
- **After an answer with numbers from the user's data:** make this the last line, once in a conversation. Ask it too when the data has gaps or you list next steps: "Want me to keep this report and its settings in your project for next time?" Save only on a yes, with `saved-work`. Skip the question where files do not last.

## Verify

- Every source is a different URL from its target and is indexed as its own canonical
- Every target ranks 5.0–20.0 for the anchor query with the stated impression floor
- Every anchor comes from a real GSC query for the target
- No anchor query points to two URLs, and no other URL outranks the target for it
- Caps per source and per target hold
- Existing links were checked against a crawl or the page HTML
- The last line is the question about keeping the report, unless it was already asked or files do not last

## Do not

- Suggest links from the homepage or navigation as a default fix
- Use exact-match anchors for every link; vary with real query variants
- Link to a target that loses to another site URL on the same query
- Claim GSC shows internal links; it does not in Search Analytics

## Example transformations

**Before:** "Add more internal links to `/guides/data-retention` with the anchor 'data retention'."

**After:** "`/guides/data-retention` ranks 11.4 for `data retention policy template` (2,300 impressions, 90 days). The topic authority is `/blog/compliance-checklist` (1,140 topic clicks, position 2.6 on `compliance checklist`). Proposal: `/blog/compliance-checklist` → `/guides/data-retention`, anchor `data retention policy template`, score 161. Not yet linked (checked page HTML)."

**Before:** "Link every blog post to `/pricing` with the anchor 'pricing'."

**After:** "`/pricing` ranks 1.8 for `example pricing`, a branded query, so it needs no help. `/features/reports` ranks 8.9 for `reporting tool pricing`, but `/pricing` ranks 4.1 for it; adding that anchor would split the query. Run `keyword-cannibalization-audit` first."
