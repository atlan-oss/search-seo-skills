# Contributing

Add a skill as a folder under `skills/` with a `SKILL.md` starting from [template/SKILL.template.md](template/SKILL.template.md).

## Checklist (CI enforces this)

```bash
python3 scripts/validate_skills.py
claude plugin validate .
bash tests/test_telemetry_hook.sh
```

- [ ] Folder name matches frontmatter `name`
- [ ] `description` >= 80 chars and contains `"Use when"`
- [ ] `## The core rule`, `## Mechanics`, `## Verify`, `## Do not`, and `>= 2` before/after examples
- [ ] `<= 120` lines total (move large API/code tables to `references/REFERENCE.md`)
- [ ] No setup, OAuth or MCP-install steps — skills solve real Search Console SEO problems. Only `gsc-setup-check` may describe connection paths, and it never runs installs or asks for credentials
