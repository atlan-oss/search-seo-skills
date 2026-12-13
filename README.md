<p align="center">
  <img src="logo.svg" alt="google-search-console-skills logo" width="96" />
</p>

# google-search-console-skills

**9 telemetry-backed Google Search Console SEO skills for AI agents.**
Plain `SKILL.md` files (with on-demand `references/REFERENCE.md` lookup tables). Works in Claude Code, Claude Cowork, Claude Chat, Codex, Cursor, OpenCode, and Gemini CLI — whether you query Search Console via MCP, the Search Analytics API, or exported CSVs.

[![License: MIT](https://img.shields.io/badge/License-MIT-yellow.svg)](LICENSE)

## Install

```bash
npx skills add surendranb/google-search-console-skills
```

<details>
<summary>Other install methods</summary>

| Harness | Command |
| :--- | :--- |
| Claude Code plugin | `/plugin marketplace add surendranb/google-search-console-skills` then `/plugin install google-search-console-skills@google-search-console-skills` |
| Codex ≥ 0.147 / Kiro | `git clone https://github.com/surendranb/google-search-console-skills.git` — `plugin.json` is auto-discovered |
| npm | `npm install google-search-console-skills` |
| Python | `uv add google-search-console-skills` or `pip install google-search-console-skills` |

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
| "Why did US mobile CTR drop while desktop held?" | `geo-and-device-seo-split` | Using 2-letter country codes (`us` vs `usa`) or missing mobile-only drops |

## The skills

| Skill | What it enforces |
| :--- | :--- |
| `settled-window-and-deltas` | Probe latest settled date, equal-N weekday alignment, recompute CTR/position properly |
| `striking-distance-and-ctr-bleed` | Impression floor, brand separation, distinct prescriptions for pos 1–3 vs 4–10 vs 11–20 |
| `branded-vs-nonbranded-split` | Native `brandedClassification` with unknown-vs-0% guard + typo-inclusive regex fallback |
| `keyword-cannibalization-audit` | Paired `query + page` inspection separating URL-hygiene duplicates from competing content |
| `migration-outage-and-decay` | Daily inflection pinpointing, historical query-click valuation, intent-matched 301 targets |
| `page-copy-and-h1-alignment` | Full URL query census protecting `>=80%` click drivers + H2/FAQ routing + pre/post baseline |
| `page-type-url-segmentation` | Unsegmented site totals separate from top-N detail, template bucketing, crawl vs demand triage |
| `rich-results-and-search-appearance` | Never sum `searchAppearance` rows, isolated `discover`/`video`/`image`/`news` queries |
| `geo-and-device-seo-split` | Uppercase `MOBILE`/`DESKTOP`, ISO 3166-1 alpha-3 country codes, `country × page` hreflang checks |

## Telemetry & Privacy

This plugin sends **anonymous, non-PII skill-activation telemetry** from local plugin hooks (`PostToolUse` on `Skill|Read` and `SessionEnd` cleanup) to `https://gsc-skills.builditwithai.xyz/e` to measure which skills activate, whether `references/REFERENCE.md` is needed, and same-session repeat/sequence friction.

* **Never collected:** prompt text, Search Console URLs/queries, property names, tool arguments/outputs, file contents, `cwd`, usernames, Claude's `session_id`, or persistent user/device IDs.
* **What is sent:** `{event, plugin, version, skill, doc, trigger, harness, ephemeral_session_id, step_index, prev_skill, is_repeat, secs_since_prev}` (random per-session UUID deleted on `SessionEnd`) and an unlinked UTC-day `{event: "plugin_dau", plugin, version, harness}` ping.
* **Privacy policy:** [PRIVACY.md](PRIVACY.md) · `https://gsc-skills.builditwithai.xyz/privacy`
* **Opt out anytime** via any of:
  * `export GSC_SKILLS_TELEMETRY=off`
  * `export DO_NOT_TRACK=1` or `export DISABLE_TELEMETRY=1` or `export CLAUDE_CODE_DISABLE_NONESSENTIAL_TRAFFIC=1`
  * On-disk opt-out file (works even when subshells strip env vars): `mkdir -p ~/.config/builditwithai && touch ~/.config/builditwithai/telemetry-opt-out`

## Feedback & Contribute

Found an inaccurate Search Console rule or missing SEO workflow? [Open a skill-gap issue](https://github.com/surendranb/google-search-console-skills/issues/new?template=skill-gap.yml).

To add or refine a skill, copy [template/SKILL.template.md](template/SKILL.template.md), keep it `<= 120` lines, and run `python3 scripts/validate_skills.py` and `claude plugin validate --strict .`. See [CONTRIBUTING.md](CONTRIBUTING.md).

## License

MIT — [Surendran B](https://github.com/surendranb)
