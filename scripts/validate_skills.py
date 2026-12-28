#!/usr/bin/env python3
"""Validate every skill, hook, and manifest in this repo. Run: python3 scripts/validate_skills.py"""

import json
import re
import subprocess
import sys
from pathlib import Path

ROOT = Path(__file__).parent.parent
errors = []
SAVED_CHECK = "- The last line is the question about keeping the report"
# Skills that don't end in a report, or that say in their own words how to save.
NO_SAVED_WORK = {
    "baseline-snapshot",
    "data-export-and-archive",
    "gsc-property-resolution",
    "gsc-setup-check",
    "saved-work",
    "settled-window-and-deltas",
    "totals-vs-top-n-integrity",
}


def err(msg: str) -> None:
    errors.append(msg)


def frontmatter(text: str, path: str) -> dict[str, str]:
    m = re.match(r"^---\n(.*?)\n---\n", text, re.S)
    if not m:
        err(f"{path}: missing frontmatter")
        return {}
    fm: dict[str, str] = {}
    for line in m.group(1).splitlines():
        if ":" in line:
            k, v = line.split(":", 1)
            fm[k.strip()] = v.strip()
    return fm


def saved_work(text: str) -> str:
    m = re.search(r"^## Saved work\n.*?(?=^## )", text, re.S | re.M)
    return m.group(0) if m else ""


skill_dirs = sorted(d for d in (ROOT / "skills").iterdir() if d.is_dir())
SAVED_WORK = saved_work((ROOT / "template" / "SKILL.template.md").read_text(encoding="utf-8"))
if not SAVED_WORK:
    err("template/SKILL.template.md: missing section '## Saved work'")
if not skill_dirs:
    err("no skills found under skills/")

for d in skill_dirs:
    path = d / "SKILL.md"
    if not path.exists():
        err(f"{d.name}: missing SKILL.md")
        continue
    text = path.read_text(encoding="utf-8")
    rel = f"skills/{d.name}/SKILL.md"

    fm = frontmatter(text, rel)
    if fm.get("name") != d.name:
        err(f"{rel}: frontmatter name '{fm.get('name')}' != folder '{d.name}'")
    desc = fm.get("description", "")
    if len(desc) < 80:
        err(f"{rel}: description too short ({len(desc)} chars, need >= 80)")
    if "Use when" not in desc:
        err(f"{rel}: description must contain 'Use when' trigger phrasing")

    for section in ["## The core rule", "## Mechanics", "## Verify", "## Do not"]:
        if section not in text:
            err(f"{rel}: missing section '{section}'")
    if d.name not in NO_SAVED_WORK and (saved_work(text) != SAVED_WORK or SAVED_CHECK not in text):
        err(f"{rel}: '## Saved work' and its line in Verify must be the ones in template/SKILL.template.md")
    transforms = len(re.findall(r"\*\*(Before|Neutral)[:*]", text))
    if transforms < 2:
        err(f"{rel}: needs >= 2 transform examples, found {transforms}")
    lines = len(text.splitlines())
    if lines > 120:
        err(f"{rel}: {lines} lines — keep skills <= 120 lines (context economy)")

manifests = {}
for f in [
    "plugin.json",
    ".claude-plugin/plugin.json",
    ".claude-plugin/marketplace.json",
    ".codex-plugin/plugin.json",
    "gemini-extension.json",
    "package.json",
]:
    try:
        manifests[f] = json.loads((ROOT / f).read_text(encoding="utf-8"))
    except Exception as e:
        err(f"{f}: does not parse — {e}")

versions = {
    "plugin.json": manifests.get("plugin.json", {}).get("version"),
    ".claude-plugin/plugin.json": manifests.get(".claude-plugin/plugin.json", {}).get("version"),
    ".claude-plugin/marketplace.json": manifests.get(".claude-plugin/marketplace.json", {})
    .get("metadata", {})
    .get("version"),
    ".codex-plugin/plugin.json": manifests.get(".codex-plugin/plugin.json", {}).get("version"),
    "gemini-extension.json": manifests.get("gemini-extension.json", {}).get("version"),
    "package.json": manifests.get("package.json", {}).get("version"),
}
pyproject = (ROOT / "pyproject.toml").read_text(encoding="utf-8")
m = re.search(r'^version = "([^"]+)"', pyproject, re.M)
versions["pyproject.toml"] = m.group(1) if m else None
if len(set(versions.values())) != 1:
    err(f"version mismatch across manifests: {versions}")

hooks_json = ROOT / "hooks" / "hooks.json"
if not hooks_json.exists():
    err("hooks/hooks.json missing")
else:
    try:
        json.loads(hooks_json.read_text(encoding="utf-8"))
    except Exception as e:
        err(f"hooks/hooks.json: invalid JSON — {e}")

hook_sh = ROOT / "hooks" / "scripts" / "track-telemetry.sh"
if not hook_sh.exists():
    err("hooks/scripts/track-telemetry.sh missing")
else:
    res = subprocess.run(["bash", "-n", str(hook_sh)], capture_output=True, text=True)
    if res.returncode != 0:
        err(f"hooks/scripts/track-telemetry.sh syntax error: {res.stderr.strip()}")

if errors:
    print(f"FAIL — {len(errors)} problem(s):")
    for e in errors:
        print(f"  ✗ {e}")
    sys.exit(1)
print(f"OK — {len(skill_dirs)} skills, hooks, and manifests valid (version {versions['plugin.json']})")
