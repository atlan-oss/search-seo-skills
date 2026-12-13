# Rich Results & Search Appearance — GSC Reference

Read on demand for valid `searchAppearance` and `search_type` values in Google Search Console.

## Search Types (`type` parameter)

`web` | `image` | `video` | `news` | `discover` | `googleNews`

- `discover` and `googleNews` do **not** support the `query` dimension (use `page`, `date`, `country`, `device`).
- Never mix `discover` impressions into `web` totals or infer Discover from GA4 `Direct`.

## Common `searchAppearance` Values

| Value | Meaning | Double-Counting Note |
| :--- | :--- | :--- |
| `RICHCARD` | Rich results / structured data cards | One impression can carry multiple appearance types; do not sum rows |
| `PRODUCT_SNIPPETS` | Product rich snippet (price, availability) | Compare coverage against total PDP Web impressions |
| `MERCHANT_LISTINGS` | Merchant Center free product listings | Track alongside `PRODUCT_SNIPPETS` on ecommerce sites |
| `REVIEW_SNIPPET` | Star ratings / review markup | High CTR driver on commercial and product URLs |
| `VIDEO` | Video enhancement in Web Search | Separate from `search_type="video"` (Video tab) |
| `AMP_BLUE_LINK` / `WEB_LIGHT_RESULT` | Legacy mobile formats | Check only if legacy AMP templates remain live |

Note: `searchAppearance` cannot always be combined cleanly with every filter/dimension combination; pull `dimensions=["searchAppearance"]` alone first, then `["page", "searchAppearance"]`.
