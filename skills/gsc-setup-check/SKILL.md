---
name: gsc-setup-check
description: Check whether this conversation can read Google Search Console data, and show the user how to add access if it can't. Use when the user asks whether Search Console is connected, how to connect GSC to Claude, why a GSC analysis has no data or a 403, before a first Search Console analysis, or when another SEO skill finds no GSC tool.
---

# GSC Setup Check

Confirm which Search Console data sources this conversation can use, then point the user to the next step.

## The core rule

**Report only the Search Console access you can see and confirm; never connect or configure anything for the user.** A setup check that guesses, or that changes settings, misleads the user about what their next analysis can do.

Workflow: `list GSC tools in this conversation` → `confirm access with one read-only site listing` → `report what works` → `offer the paths that fit` → `run Verify`.

## Mechanics

1. **List the GSC tools you have.** Look at the tools available in this conversation. Count a tool as GSC access only if it can list Search Console sites or run Search Analytics queries. Name each one by its connector or server name.
2. **Confirm with one read-only site listing.** List the sites (properties) the signed-in account can see, with each site's permission level. This call reads metadata only, so it needs no extra approval. Ask the user before any other call. Report the number of properties found, or the exact error.
3. **Report the result in three lines.** What GSC tools are available, whether the listing worked, and which properties the user can analyze, written exactly as the API returns them (`sc-domain:example.com` or `https://www.example.com/`).
4. **Flag the property the user means.** If the user named a site, match it to the list. A Domain property (`sc-domain:`) covers every protocol and subdomain. A URL-prefix property covers only that exact prefix, including `https://`, `www.` and the trailing slash. If the match is unclear, hand off to `gsc-property-resolution`.
5. **If no GSC tool is available, offer the paths that fit the surface.**
   - Any surface: paste or upload a Search Console export. The Performance report exports to CSV or Google Sheets, but each table stops at 1,000 rows, so name the tables the next skill needs (Queries, Pages, Countries, Devices, Dates).
   - claude.ai, the desktop app and Cowork: add a connector from Claude's connector directory that includes Search Console, or turn on one that is connected but off in this conversation. If you can search the directory in this conversation, search for "Search Console" and show what you find. Tell the user that third-party connectors usually need an account with that vendor.
   - Claude Code, or Cowork on the user's computer: add a connector from Claude's connector directory, or use a Search Console MCP server that the user or their organization already runs.
   - Large sites or long history: Search Console's bulk data export to BigQuery has no 1,000-row limit, but it starts on the day it is turned on and has no backfill.
6. **If the listing fails, name the likely cause.**
   - `403` or "user does not have sufficient permission": the signed-in Google account or service account is not a user on that property. The fix is in Search Console → Settings → Users and permissions, done by a property owner.
   - `400` on a site URL: the property string is wrong (`example.com` instead of `sc-domain:example.com`, or a missing trailing slash).
   - Authentication error: the connector or server needs signing in again, or its credentials file is missing.
   - Empty site list: the account has no Search Console access at all.
7. **Note what the access level allows.** Restricted users can read performance and inspection data. Submitting or deleting sitemaps needs Full or Owner permission.
8. **Hand back.** If another SEO skill sent you here, return to it once data is available, from a tool or an export.

## Verify

- The report names each GSC tool found, or says that none is available
- The only call made without the user's approval was one read-only site listing
- Property strings are reported exactly as the API returned them
- Every suggested path fits the surface the user is on
- No connector, server, credential or Search Console setting was added or changed

## Do not

- Claim Search Console access from a tool's name alone without a confirmed listing
- Say that Google offers a Search Console connector in Claude's directory unless a directory search shows one
- Ask for API keys, service-account JSON, tokens or passwords in the conversation
- Run installs, OAuth flows or setup commands for the user
- Treat a 1,000-row UI export as the full dataset

## Example transformations

**Before:** "I can't access Search Console, so I can't help with this."

**After:** "No Search Console tool is available in this conversation. You can export the Performance report (Queries and Pages tabs) as CSV and paste it here, and I'll run the analysis now. Note that each tab stops at 1,000 rows. For ongoing access, add a connector that includes Search Console from Claude's connector directory; third-party connectors usually need an account with that vendor."

**Before:** "Your Search Console is connected, but the site returned an error, so it's broken."

**After:** "A Search Console tool is available and lists 2 properties: `sc-domain:example.com` (Full) and `https://blog.example.com/` (Restricted). Your request used `example.com`, which caused the 400. I'll use `sc-domain:example.com`, which covers the blog too."
