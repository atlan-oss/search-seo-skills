---
name: query-intent-classification
description: Classify Google Search Console queries by search intent in any language, and report the share of clicks and impressions per intent. Use when the user asks to classify query intent, find purchase-intent or commercial queries, size informational vs transactional traffic, classify Japanese / Dutch / Arabic queries, or track long conversational prompt-like queries.
---

# Query Intent Classification

Label each query by what the searcher wants, with a written rubric, then report intent share from the right totals.

## The core rule

**Classify intent by meaning with a written rubric, never by English keyword lists.** Keyword lists like "buy" or "best" miss other languages, miss phrasing variants and mislabel brand queries, so the intent shares they produce look precise and are wrong.

Workflow: `pull query rows` → `write the rubric` → `classify each query by meaning` → `sample-check accuracy` → `report intent share` → `flag prompt-like queries` → `run Verify`.

## Mechanics

1. **Pull the rows.** Request dimension `query` (add `page` if the user needs intent per URL) over at least 28 settled days. Paginate with `startRow` (`rowLimit` max 25,000). If no GSC data is available, run `gsc-setup-check`.
2. **Write the rubric before you classify.** Show it to the user. One label per query:
   - **Informational:** wants to learn or understand ("what is", how-to, definitions, guides).
   - **Commercial investigation:** compares or evaluates options before buying ("best", "vs", reviews, alternatives, pricing comparisons).
   - **Transactional:** wants to act now (buy, order, sign up, download, get a quote, free trial).
   - **Navigational / brand:** wants a specific site, brand, product name, login or page.
   - **Local:** wants a place or service nearby (city names, "near me", opening hours).
   If a query fits two labels, pick the stronger action. Use `unclear` for queries you cannot judge; do not force a label.
3. **Classify in the query's own language.** Judge meaning directly in Japanese, Dutch, Romanian, Arabic or any other language. Do not translate to English and match words.
4. **Use brand data when it exists.** If the property has `brandedClassification`, use it to mark brand queries (data from 2026-02-21 only). Empty means unknown, not 0%. Otherwise follow `branded-vs-nonbranded-split`.
5. **Sample-check accuracy.** Take a random sample of at least 50 queries, or 10% if smaller, and check each label again. Report the agreement rate. If it is below 90%, fix the rubric and classify again.
6. **Report share from sums.** Per intent: clicks, impressions, CTR (`sum clicks / sum impressions`), share of classified clicks and impressions. Query rows exclude anonymized queries, so state that shares cover classified rows only, and give the gap to property totals from a request with no query dimension.
7. **Flag prompt-like queries as a separate trend.** A query is prompt-like if it has 7+ words, or is a full question. For languages without spaces (Japanese, Chinese, Thai), use question form or length in characters, and state the rule. Report their count, impressions and clicks per month, so the trend is visible. This flag is separate from intent: a prompt-like query still gets one intent label.

## Saved work

- **Before pulling data:** if the project folder has `.search-seo-skills/`, use the `saved-work` skill to reuse its settings and compare with the last report.
- **After an answer with numbers from the user's data:** make this the last line, once in a conversation. Ask it too when the data has gaps or you list next steps: "Want me to keep this report and its settings in your project for next time?" Save only on a yes, with `saved-work`. Skip the question where files do not last.

## Verify

- The rubric was written and shown before classifying
- Non-English queries were judged in their own language, not by keyword match
- A sample check was run, and the agreement rate is reported
- Shares are computed from summed clicks and impressions, not averaged
- The report states the anonymized-query gap to property totals
- Prompt-like queries are reported as their own trend, with the rule used
- The last line is the question about keeping the report, unless it was already asked or files do not last

## Do not

- Use an English regex (`buy|best|price`) to classify any language
- Present intent shares as exact without the sample-check rate
- Treat GSC impressions as search volume
- Average CTR across queries instead of dividing summed clicks by summed impressions

## Example transformations

**Before:** "Only 3% of your queries are transactional. I matched 'buy', 'price' and 'order', and your Dutch site barely uses them."

**After:** "Using the rubric on 4,120 Dutch queries (judged in Dutch, so 'kopen' and 'bestellen' count as transactional): transactional 18% of clicks, commercial investigation 27%, informational 41%, brand 14%. The sample check agreed on 47 of 50 (94%). Classified rows cover 71% of property clicks; the rest are anonymized."

**Before:** "Long queries are just noise. Ignore them."

**After:** "Prompt-like queries (7+ words or question form) grew from 2,300 to 5,900 impressions per month over 6 months, with 1.1% CTR. Most are informational. This trend shows searchers asking full questions, so track it monthly as its own segment."
