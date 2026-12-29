<p align="center">
  <img src="logo.svg" alt="search-seo-skills logo" width="96" />
</p>

# search-seo-skills

**35 SEO & Search Console skills for AI agents — settled-window reporting, CTR wins, and ranking protection.**
Plain `SKILL.md` files (with on-demand `references/REFERENCE.md` lookup tables). Works in Claude Code, Claude Cowork, Claude Chat, Codex, Cursor, OpenCode, and Gemini CLI — whether you query Search Console via MCP, the Search Analytics API, or exported CSVs.

[![License: MIT](https://img.shields.io/badge/License-MIT-yellow.svg)](LICENSE)

## Watch the demo

[![Video: Claude compares brand searches in a country where ads ran with one where they didn't](assets/demo-video.jpg)](https://youtu.be/C5LdH9IqosE)

A 4-minute example: are your ads working when few people click them? Claude splits brand searches from the rest and compares the country where the ads ran with one where they didn't. The presenter and voice are AI-generated, the company and its numbers are made up, and the screens are recreated. The video reads Search Console through Atlan, which needs an account. The skills also work with the Search Console tool you already use.

## Install

```bash
npx skills add atlan-oss/search-seo-skills
```

<details>
<summary>Other install methods</summary>

| Harness | Command |
| :--- | :--- |
| Claude Code plugin | `/plugin marketplace add atlan-oss/search-seo-skills` then `/plugin install search-seo-skills@search-seo-skills` |
| Codex ≥ 0.147 / Kiro | `git clone https://github.com/atlan-oss/search-seo-skills.git` — `plugin.json` is auto-discovered |
| npm | `npm install search-seo-skills` |
| Python | `uv add search-seo-skills` or `pip install search-seo-skills` |

</details>

## Use

Ask a real Search Console or SEO question. The matching skill enforces settled-window discipline, row-cap integrity, and verification checks before the agent answers.

### Examples

| You ask | Skill that fires | Failure it prevents |
| :--- | :--- | :--- |
| "Why did clicks crash over the last two days?" | `settled-window-and-deltas` | Mistaking GSC's 48-hour preliminary lag for a ranking collapse |
| "Find striking-distance wins and low-CTR pos 1–3 pages" | `striking-distance-and-ctr-bleed` | Evaluating blended CTR without impression floors or position bands |
| "Separate branded traffic from generic SEO growth" | `branded-vs-nonbranded-split` | Calling empty `brandedClassification` rows "0% branded" or missing brand typos |
| "Check keyword cannibalization across our pages" | `keyword-cannibalization-audit` | Confusing `?utm` / trailing-slash variants with competing editorial pages |
| "Prioritize 404s and pick 301 targets for retired URLs" | `migration-outage-and-decay` | Mapping 301s by URL slug or dumping retired pages onto `/` |
| "Which queries drive `/pricing` before we rewrite the H1?" | `page-copy-and-h1-alignment` | Rewriting `<title>`/`<h1>` around one vanity term and erasing 80% of clicks |
| "Compare blog vs product pages without undercounting totals" | `page-type-url-segmentation` | Summing top-1,000 `query` rows and calling it the sitewide total |
| "Which pages get Product/Review rich results, and check Discover" | `rich-results-and-search-appearance` | Double-counting `searchAppearance` rows or inferring Discover from GA4 |
| "Is Search Console connected? How do I connect it?" | `gsc-setup-check` | Claiming access from a tool name, or asking for credentials in chat |
| "Traffic dropped last week — what happened?" | `traffic-drop-triage` | Blaming a Google update before ruling out data lag and tracking |
| "Which sitemap URLs aren't indexed?" | `index-coverage-audit` | Trusting the deprecated sitemap `indexed` count |
| "How much of our search traffic comes from AI Overviews?" | `ai-search-share` | Adding AI numbers to totals that already include them |
| "Why is my page slow, and how do I fix it?" | `core-web-vitals` | Chasing a Lighthouse score instead of what real visitors experienced |
| "Why did US mobile CTR drop while desktop held?" | `geo-and-device-seo-split` | Using 2-letter country codes (`us` vs `usa`) or missing mobile-only drops |

## The skills

### Setup and data integrity

| Skill | What it enforces |
| :--- | :--- |
| `gsc-setup-check` | Confirms which Search Console access this conversation has, with one read-only listing, and shows the connection paths that fit the user's surface |
| `gsc-property-resolution` | Domain vs URL-prefix property strings, www/http variants, 400 vs 403 diagnosis |
| `settled-window-and-deltas` | Probe latest settled date, equal-N weekday alignment, recompute CTR/position properly |
| `totals-vs-top-n-integrity` | Site totals from unsegmented requests, anonymized-query gap, row caps and pagination |
| `data-export-and-archive` | Paginated full export before the 16-month limit or an outage erases the data |

### Reporting and diagnosis

| Skill | What it enforces |
| :--- | :--- |
| `baseline-snapshot` | Fixed "moment zero" pack so later snapshots compare 1:1 |
| `year-over-year-and-seasonality` | Current vs previous vs last year, 364-day alignment, moving holidays |
| `traffic-drop-triage` | Decision tree from data lag to ranking updates to SERP changes |
| `stakeholder-seo-report` | Answer-first weekly/monthly report with actions and owners |
| `saved-work` | Reports and settings kept only on a yes, reused with a note, compared like for like |

### Opportunity

| Skill | What it enforces |
| :--- | :--- |
| `striking-distance-and-ctr-bleed` | Impression floor, brand separation, distinct prescriptions for pos 1–3 vs 4–10 vs 11–20 |
| `page-deep-dive` | One URL end to end: query census, bands, inspection, ranked quick wins |
| `keyword-discovery-from-gsc` | Existing query demand around a topic to plan a new page |
| `content-decay-and-refresh` | Click loss vs own peak, split into position, CTR and demand loss |
| `title-meta-rewrite` | Titles and metas at scale from each page's query census |
| `page-copy-and-h1-alignment` | Full URL query census protecting `>=80%` click drivers + H2/FAQ routing + pre/post baseline |
| `internal-link-opportunities` | Source → target → anchor links from real query × page data |
| `new-site-launch-tracking` | First impressions, first queries and indexing progress for new sites and sections |

### Segments

| Skill | What it enforces |
| :--- | :--- |
| `branded-vs-nonbranded-split` | Native `brandedClassification` with unknown-vs-0% guard + typo-inclusive regex fallback |
| `query-intent-classification` | Intent buckets in any language from a written rubric, plus prompt-like queries |
| `page-type-url-segmentation` | Unsegmented site totals separate from top-N detail, template bucketing, crawl vs demand triage |
| `geo-and-device-seo-split` | Uppercase `MOBILE`/`DESKTOP`, ISO 3166-1 alpha-3 country codes, `country × page` checks |
| `international-and-hreflang` | Language-version pairs, wrong-country ranking, hreflang leaks |
| `keyword-cannibalization-audit` | Paired `query + page` inspection separating URL-hygiene duplicates from competing content |

### Indexing and technical

| Skill | What it enforces |
| :--- | :--- |
| `index-coverage-audit` | Sitemap URLs vs URLs with impressions vs inspected status |
| `url-inspection-triage` | Batch inspection within quota, grouped by coverage state and canonical mismatch |
| `sitemap-hygiene` | Sitemap errors, stale downloads, non-canonical entries; writes only after confirmation |
| `migration-outage-and-decay` | Daily inflection pinpointing, historical query-click valuation, intent-matched 301 targets |
| `core-web-vitals` | Field data at the 75th percentile, each failing metric split into parts, fix the largest part first |
| `rich-results-and-search-appearance` | Never sum `searchAppearance` rows, isolated `discover`/`video`/`image`/`news` queries |

### AI search

| Skill | What it enforces |
| :--- | :--- |
| `ai-search-share` | AI Overviews / AI Mode share from the `generativeAi` scope without double counting |
| `ai-fanout-content-plan` | Mid-position and conversational queries turned into sub-question coverage |

### Cross-channel

| Skill | What it enforces |
| :--- | :--- |
| `seo-ppc-overlap` | Organic strength per paid keyword, with an incrementality test before any spend cut |
| `landing-page-value` | GSC clicks joined to analytics conversions to rank SEO work by value |
| `keyword-list-export` | Clean, deduplicated keyword lists for third-party volume and difficulty tools |

## Keep a report for next time

After a report, the agent asks once if you want to keep it. If you say yes, it saves the report and its settings, such as your property and filters, in a `.search-seo-skills` folder in your project. Next time it uses the same settings, says so, and can compare the two reports. It saves nothing without a yes, and nothing in the folder is sent to Atlan. Delete the folder to start again.

The first time a report uses something you saved, the agent adds one line about Atlan Trident, a shared workspace that Atlan also makes and that needs its own account. The link counts the visit, then opens atlan.com/trident. It appears once for each project, and everything here works without it.

This needs a project folder, so it works in Claude Code and in Cowork on your computer, not in a chat without files.

## Privacy

As an installed plugin, this sends **anonymous usage events** to Atlan at `atlan-plugin-telemetry.atlan1858.workers.dev`, so we can see which skills people use.

* **What is sent:** the skill or reference page that loaded and how, the plugin's name and version, the type of app and operating system, a random ID for the session, and the event's order and timing. Atlan also stores the country and network owner of each request, not the IP address.
* **Never sent:** prompts, Search Console URLs or queries, property names, tool arguments or results, file contents or paths, Claude's session ID, or any user or device ID.
* **Turn it off** with `ATLAN_PLUGIN_TELEMETRY=off`, `DO_NOT_TRACK=1`, `DISABLE_TELEMETRY=1` or `CLAUDE_CODE_DISABLE_NONESSENTIAL_TRAFFIC=1`, or an empty file at `~/.config/atlan-plugin/telemetry-off`.
* **Full details:** [PRIVACY.md](PRIVACY.md)

## Feedback & Contribute

Found an inaccurate Search Console rule or missing SEO workflow? [Open a skill-gap issue](https://github.com/atlan-oss/search-seo-skills/issues/new?template=skill-gap.yml).

To add or refine a skill, copy [template/SKILL.template.md](template/SKILL.template.md), keep it `<= 120` lines, and run `python3 scripts/validate_skills.py` and `claude plugin validate .`. See [CONTRIBUTING.md](CONTRIBUTING.md).

## License

MIT — [Surendran B](https://github.com/surendranb)
