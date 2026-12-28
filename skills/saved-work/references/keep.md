# Keep a report

Read this only after the user said yes, or asked you to save.

Write to `.search-seo-skills/` in the folder the user is working in. Create it if needed. Two kinds of file go there.

## `.search-seo-skills/settings.md`

The settings behind the report, so the next one starts the same way: property, search type, brand terms, page filters, country or device filters and time zone. Keep only what the report used or the user told you. One section for each property:

```md
## sc-domain:example.com

- Setting: brand terms `acme, acmee`
  Saved: 2026-12-16. From: the user
```

"From" is `the user` when they said it, or `this report` when you chose it and they accepted the report.

If the file already has a different value for the same setting, show both and ask which to keep. Leave the rest of the file as it is.

## `.search-seo-skills/reports/<end date>-<skill>-<property>.md`

For example `.search-seo-skills/reports/2026-12-16-traffic-drop-triage-sc-domain-example-com.md`. Use only letters, numbers and hyphens in the name. If that file exists, add `-2`. Never write over an older report.

Start with the property, both date windows, the filters, the tool used and the date you ran it. Then the report as the user saw it, with its numbers and caveats.

## Leave out

- Passwords, keys and tokens
- Raw exports beyond the tables in the report
- Anything the user asked you to leave out

## Then tell the user

One or two sentences: which files you wrote, that the next report will use them, and that anyone who can open this project can read them. In a Git repository, say that they are included when someone commits them. If writing failed, say that nothing was saved.
