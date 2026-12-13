# Branded vs Non-Branded — GSC Reference

Read on demand when querying `brandedClassification` or building fallback brand filters.

## `brandedClassification` Rules

- **Values:** `'BRANDED'` | `'NON_BRANDED'`
- **Data availability:** Exists from `2026-02-21` onward, and only for top-level properties with sufficient query and impression volume.
- **Empty-result rule:** Properties outside eligibility return **0 rows** (not `0%`). Report branded share as **UNKNOWN** and fall back to `query` regex approximation.
- **Filter restriction:** Supports `operator: "equals"` only. **Cannot** be combined with a `query` filter in the same request.
- **Allowed paired dimensions:** `page`, `device`, `country`, `date`.

## Fallback Query Regex Template

When `brandedClassification` returns 0 rows, run two queries (`includingRegex` and `excludingRegex`) with `row_limit >= 5000`:

```json
{
  "dimension": "query",
  "operator": "includingRegex",
  "expression": "(?i)(brandname|brand-name|brand name|brandname\\.com|common-typo)"
}
```

Always compare `sum(branded_clicks) + sum(nonbranded_clicks)` against unsegmented site clicks (`dimensions=[]`) to state the anonymized/long-tail gap.
