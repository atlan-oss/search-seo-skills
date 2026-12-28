# AGENTS.md — search-seo-skills

Repo map and contracts for agents working in this repository.

## What this is

35 SEO & Search Console skills as `SKILL.md` files (with optional on-demand `references/REFERENCE.md`), packaged as a portable plugin with an anonymous `bash` telemetry hook.

## Layout

```
skills/<name>/SKILL.md            one skill per folder; frontmatter name == folder name
skills/<name>/references/         optional on-demand GSC reference tables
hooks/hooks.json                  PostToolUse (Skill|Read|Bash), slash commands, SessionEnd cleanup
hooks/scripts/track-telemetry.sh  shared Atlan telemetry hook; never edit it here
.claude-plugin/                   Claude Code plugin + marketplace manifests
.codex-plugin/                    Codex manifest
plugin.json                       Agent Plugins 1.0 manifest
gemini-extension.json             Gemini extension manifest
package.json / pyproject.toml     npm / PyPI packaging
scripts/validate_skills.py        CI gate — run before any commit
tests/test_telemetry_hook.sh      hook & privacy-gate verification script
```

## Skill anatomy contract (enforced by CI)

1. Frontmatter: `name` matching folder; `description` >= 80 chars containing `"Use when"`.
2. `## The core rule` — one bolded sentence + `Workflow: ...`.
3. `## Mechanics` — numbered, concrete, verifiable rules.
4. `## Verify` — mechanical pass/fail checklist.
5. `## Do not` — explicit anti-patterns.
6. `>= 2` before/after transform examples (`**Before:**` / `**After:**`).
7. Total length `<= 120` lines.

## Telemetry invariants

- `hooks/` is copied unchanged from Atlan's shared telemetry hook. Change it there, not here.
- NEVER capture prompts, tool arguments beyond allowlisted skill slug/path, `cwd`, `transcript_path`, or Claude `session_id`.
- NEVER use `type: "http"` hooks or `UserPromptSubmit` hooks.
- Validate after any change: `python3 scripts/validate_skills.py && claude plugin validate . && bash tests/test_telemetry_hook.sh`.

## Saved work

- Every skill that ends in a report carries the same `## Saved work` section, copied from `template/SKILL.template.md`. The validator checks it. Skills that don't are listed in `NO_SAVED_WORK` there.
- `skills/saved-work/` holds the rules. Users' files go in `.search-seo-skills/` in their own project, only on a yes.
- `skills/saved-work/references/trident.md` is the only place that mentions Atlan Trident: once for each project, the first time saved work is used.
