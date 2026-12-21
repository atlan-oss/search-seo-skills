---
name: gsc-property-resolution
description: Pick the right Search Console property and exact site string before any query, and explain 400 vs 403 errors. Use when the user asks which GSC property to use, Domain vs URL-prefix, www vs non-www, http vs https, a subfolder property, why a site returns 400 or 403, or whether the non-www root has any data.
---

# GSC Property Resolution

Resolve the property and the exact `siteUrl` string before you pull any Search Console data.

## The core rule

**Query the property that holds the full data for the scope the user means, written exactly as the site list returns it.** A wrong or narrow property returns a valid but partial answer, and nobody notices the missing traffic.

Workflow: `list sites with permission level` → `map the user's scope to candidate properties` → `check data in each candidate` → `pick the widest one that covers the scope` → `run Verify`.

## Mechanics

1. **Start from the site list.** List the properties the account can see. Copy each `siteUrl` exactly. If no GSC tool is available, run `gsc-setup-check`.
2. **Know the two property types.**
   - Domain: `sc-domain:example.com`. Covers every protocol (`http`, `https`) and every subdomain (`www`, `blog`, `shop`).
   - URL-prefix: `https://www.example.com/`. Covers only URLs that start with that exact string, including protocol, host and trailing slash. `https://example.com/` and `http://www.example.com/` are separate properties.
   - Subfolder URL-prefix: `https://www.example.com/blog/`. Covers only that folder.
3. **Prefer the Domain property when it exists.** It holds the full data for the whole domain. Narrow to a section with a `page` filter (`contains` or `includingRegex`), not with a narrower property.
4. **Use a URL-prefix property only when** no Domain property is visible to this account, or the user asks for exactly that prefix. Say in the report which host and protocol the numbers cover.
5. **Diagnose errors by code.**
   - `400` (bad request, invalid site): the string is wrong. Common causes: `example.com` instead of `sc-domain:example.com`, a missing trailing slash, `http` instead of `https`.
   - `403` (insufficient permission): the string is valid but the signed-in account is not a user on that property. A property owner must add it in Settings → Users and permissions.
   - A string that is not in the site list returns `403` even when the property exists for another account. Check the list before you call it a bad string.
6. **Check whether a variant has data.** To answer "does the non-www root have any data", query the Domain property with `dimensions=["page"]` and a `page` filter `includingRegex` `^https?://example\.com/` over the last 90 settled days. Zero rows means Google shows no URLs on that host. Repeat for `http://` if needed.
7. **Resolve overlaps.** When both `sc-domain:example.com` and `https://www.example.com/` exist, the Domain property holds the full data; the URL-prefix one is a subset. Their totals differ by the traffic on other hosts and protocols. Never add the two.
8. **Check host share.** On the Domain property, group `page` rows by host (`www`, root, subdomains) to show where traffic lands. Use this to explain why a URL-prefix property shows less.

## Verify

- The chosen `siteUrl` appears verbatim in the site list
- The report states the property type and what it covers (protocols, hosts, folder)
- A 400 and a 403 got different diagnoses
- No totals were summed across overlapping properties
- Variant checks used a `page` regex on the Domain property, not a guess

## Do not

- Pass `example.com`, `www.example.com` or a URL without its trailing slash as `siteUrl`
- Report a URL-prefix property's totals as "the site's traffic" when a Domain property exists
- Add Domain and URL-prefix totals together
- Create, verify or delete properties, or change users, for the user

## Example transformations

**Before:** "Search Console shows only 4,200 clicks last month for `https://www.example.com/`, so organic traffic is small."

**After:** "`https://www.example.com/` is a URL-prefix property. It excludes `blog.example.com` and the non-www host. The Domain property `sc-domain:example.com` shows 9,800 clicks for the same 28 settled days. The blog subdomain holds 5,300 of them. I'll report from the Domain property."

**Before:** "The API returned 403 for `https://example.com/`, so the string must be wrong."

**After:** "`https://example.com/` is not in this account's site list, so the 403 does not prove the string is wrong. The list shows `sc-domain:example.com` (Full). That property covers the non-www host. A `page` regex `^https://example\.com/` returns 0 rows in 90 days, so the non-www root has no search data."
