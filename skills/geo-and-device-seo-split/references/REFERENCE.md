# Geo and Device SEO — GSC Reference

Read on demand for Google Search Console ISO 3166-1 alpha-3 country codes and device filter rules.

## Device Filter Values (Exact Uppercase)

`DESKTOP` | `MOBILE` | `TABLET`

## Common Country Codes (ISO 3166-1 alpha-3, lowercase in GSC API)

| Country | GSC Code | Wrong (Do Not Use) |
| :--- | :--- | :--- |
| United States | `usa` | `us` |
| United Kingdom | `gbr` | `uk`, `gb` |
| India | `ind` | `in` |
| Germany | `deu` | `de` |
| Netherlands | `nld` | `nl` |
| France | `fra` | `fr` |
| Canada | `can` | `ca` |
| Australia | `aus` | `au` |
| Japan | `jpn` | `jp` |
| Brazil | `bra` | `br` |
| Singapore | `sgp` | `sg` |
| United Arab Emirates | `are` | `ae` |

## `filterLists` Rule

To filter multiple countries or devices in one request, use `filterLists` (supported on `country` and `device`), and never pass the same dimension in both `filters` and `filterLists`.
