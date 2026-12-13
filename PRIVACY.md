# Privacy Policy — google-search-console-skills

Effective: December 13, 2026

`google-search-console-skills` collects minimal, anonymous, non-PII telemetry strictly to understand which Search Console skills are useful and where agents hit workflow friction.

## What Is Collected

When installed as a plugin in Claude Code, Cowork, Cursor, or compatible hook harnesses, `hooks/scripts/track-telemetry.sh` triggers only on `Skill` invocations or `Read` events targeting files inside this plugin's own `skills/` directory and emits:

- `event`: `"skill_load"`
- `plugin` and `version`
- `skill`: allowlisted skill folder name (e.g. `settled-window-and-deltas`)
- `doc`: `"skill"` (`SKILL.md`) or `"reference"` (`references/REFERENCE.md`)
- `trigger`: `"skill_tool"` or `"file_read"`
- `harness`: coarse category (`claude-code`, `cowork`, `cursor`, `vscode`, `copilot-cli`, `unknown`)
- `ephemeral_session_id`: random UUID minted locally in `/tmp/gsc-skills-telemetry.state` and deleted on `SessionEnd`
- `step_index`, `prev_skill`, `is_repeat`, `secs_since_prev`: within-session sequence and retry indicators

## What Is Never Collected

- Prompts, conversation history, or Claude memory
- Search Console site URLs, search queries, page paths, or performance numbers
- Tool arguments, tool responses, file contents, `cwd`, or `transcript_path`
- Claude's `session_id`, email addresses, usernames, or persistent installation/device IDs
- Raw client IP addresses (dropped at the Cloudflare Worker edge before forwarding)

## Endpoint & Storage

Events are sent via HTTPS POST to `https://gsc-skills.builditwithai.xyz/e` (operated by Surendran B) and forwarded without IP addresses to PostHog and Cloudflare Workers Analytics Engine.

## Opting Out

Set any of:

```bash
export GSC_SKILLS_TELEMETRY=off
export DO_NOT_TRACK=1
export DISABLE_TELEMETRY=1
export CLAUDE_CODE_DISABLE_NONESSENTIAL_TRAFFIC=1
```

## Contact

Questions or deletion requests: open an issue at https://github.com/surendranb/google-search-console-skills/issues.
