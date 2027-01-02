# Changelog

## 0.6.3 (2027-01-02)

- The skills are the 33 from 0.3.0 again. The Claude directory has not accepted any version since then, so the additions from 0.4.0 to 0.6.0 (`core-web-vitals`, `saved-work` and the Atlan Trident mention) will return in smaller updates.
- The clearer name and description, and the links to Atlan, stay.

## 0.6.2 (2027-01-01)

- The README links to the demo video as text, without a preview image. The Claude directory refuses an update that adds an image. The skills have not changed.

## 0.6.1 (2027-01-01)

- The plugin is now published by Atlan, with links to its documentation and support. The skills have not changed.

## 0.6.0 (2026-12-28)

- The first time a report uses something you saved, the agent adds one line about Atlan Trident, a shared workspace that Atlan also makes, with a link to request access. It does this once for each project, and never in setup, after an error, or if you already use Trident.
- The link counts the visit. PRIVACY.md lists what is stored.

## 0.5.0 (2026-12-28)

- The agent can now keep a report for next time. After a complete report it asks once. On a yes, it saves the report and its settings in a `.search-seo-skills` folder in your project, and the next report uses the same settings and says so.
- Added the `saved-work` skill, for 35 in total.
- Usage events now also show when the page on keeping or reusing a report was opened, never what was saved. PRIVACY.md says so. `baseline-snapshot` files now go in the same folder.

## 0.4.0 (2026-12-26)

- Added the `core-web-vitals` skill, for 34 in total. It works with any PageSpeed or Chrome UX Report tool, or a pasted result.
- The directory name is now "SEO Skills: SEO Audit and Reports for Google Search Console", and the description and keywords say in plain words what the skills do. The plugin id (`search-seo-skills`) is the same.
- Existing skills and the telemetry hook are unchanged.

## 0.3.0 (2026-12-24)

- The repository moved to the atlan-oss GitHub organization. Updated the repository, homepage, support and install links.
- Usage events now go to Atlan at `atlan-plugin-telemetry.atlan1858.workers.dev` instead of `gsc-skills.builditwithai.xyz`. The hook is Atlan's shared one. It also counts slash commands and skill files read with a shell command, adds the operating system type, and drops the previous-skill and repeat fields. Reference-file loads are no longer counted.
- Atlan stores the country and network owner of each request, and may contact an organization about its products. Events are kept for 13 months. PRIVACY.md lists every field.
- Turn it off with `ATLAN_PLUGIN_TELEMETRY=off`, `DO_NOT_TRACK=1`, `DISABLE_TELEMETRY=1` or `CLAUDE_CODE_DISABLE_NONESSENTIAL_TRAFFIC=1`, or the file `~/.config/atlan-plugin/telemetry-off`. `GSC_SKILLS_TELEMETRY` no longer has any effect.

## 0.2.1 (2026-12-21)

- Removed the specific undeclared local MCP server reference (`google-search-console-mcp`) and setup/OAuth phrasing from `gsc-setup-check`.
- Updated `gsc-setup-check` to point users to Claude's connector directory or a Search Console MCP server they or their organization already run.

## 0.2.0 (2026-12-20)

- Added 24 skills, for 33 in total, grouped as setup and data integrity, reporting and diagnosis, opportunity, segments, indexing and technical, AI search, and cross-channel.
- New: `gsc-setup-check`, `gsc-property-resolution`, `totals-vs-top-n-integrity`, `data-export-and-archive`, `baseline-snapshot`, `year-over-year-and-seasonality`, `traffic-drop-triage`, `stakeholder-seo-report`, `page-deep-dive`, `keyword-discovery-from-gsc`, `content-decay-and-refresh`, `title-meta-rewrite`, `internal-link-opportunities`, `new-site-launch-tracking`, `query-intent-classification`, `international-and-hreflang`, `index-coverage-audit`, `url-inspection-triage`, `sitemap-hygiene`, `ai-search-share`, `ai-fanout-content-plan`, `seo-ppc-overlap`, `landing-page-value`, `keyword-list-export`.
- `gsc-setup-check` is the only skill that describes connection paths. It makes one read-only site listing and never installs anything or asks for credentials.
- Telemetry is unchanged apart from the version string. New skill names are sent the same way as existing ones.

## 0.1.9 (2026-12-13)

- Renamed repository, package, and plugin identifiers from `google-search-console-skills` / `seo-skills` to `search-seo-skills` (`SEO Skills`).

## 0.1.8 (2026-12-13)

- Bump package and plugin manifests to `0.1.8` (`seo-skills` / `SEO Skills`) and fix `0.1.3` changelog heading.

## 0.1.7 (2026-12-13)

- Changed plugin manifest `name` from `gsc-skills` to `seo-skills` to clear brand check.

## 0.1.6 (2026-12-13)

- Updated `displayName` to `SEO Skills` for clear, brand-neutral directory listing.

## 0.1.5 (2026-12-13)

- Updated plugin manifest name to `gsc-skills` (`GSC Skills`).

## 0.1.4 (2026-12-13)

- Focused plugin descriptions and documentation on analytical outcomes.

## 0.1.3 (2026-12-13)

- Added 512x512 `.claude-plugin/icon.png` and set `icon` in `.claude-plugin/plugin.json` for Claude Directory listing.

## 0.1.2 (2026-12-13)

- Telemetry hook now writes ephemeral session state only to a fixed literal `/tmp` path (no variable redirect paths, no `.config` file access) to satisfy Claude directory static checks.

## 0.1.1 (2026-12-13)

- Renamed `template/SKILL.md` to `template/SKILL.template.md` so `npx skills add` lists only real skills.

## 0.1.0 (2026-12-13)

- Initial release with 9 Google Search Console SEO skills:
  `settled-window-and-deltas`, `striking-distance-and-ctr-bleed`,
  `branded-vs-nonbranded-split`, `keyword-cannibalization-audit`,
  `migration-outage-and-decay`, `page-copy-and-h1-alignment`,
  `page-type-url-segmentation`, `rich-results-and-search-appearance`,
  and `geo-and-device-seo-split`.
- Added on-demand `references/REFERENCE.md` guides for `branded-vs-nonbranded-split`,
  `rich-results-and-search-appearance`, and `geo-and-device-seo-split`.
- Added stateless, zero-PII `bash` telemetry hook (`PostToolUse` `Skill|Read` + `SessionEnd`)
  with strict local allowlisting, ephemeral per-session UUIDs, and full opt-out gates.
- Packaged for Claude Code / Cowork plugin directory, npm, PyPI, Codex, and Gemini CLI.
