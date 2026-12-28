---
name: core-web-vitals
description: Diagnose slow, laggy or jumping pages from Core Web Vitals (LCP, INP, CLS), find the cause of each failing metric and give the fix in order of impact. Use when the user asks why a page is slow, about page speed for SEO, a failing Core Web Vitals or PageSpeed Insights result, LCP, INP or CLS, or a "poor URLs" report in Search Console.
---

# Core Web Vitals

Start from what real visitors experienced, then fix the part of the metric that takes the time.

## The core rule

**Judge a page on field data from real visitors at the 75th percentile, and use lab tests only to find the cause.** A Lighthouse score of 95 can belong to a page that fails for real visitors, and a score of 50 to one that passes.

Workflow: `get field data` → `name the failing metric` → `split it into parts` → `fix the largest part` → `run Verify`.

## Mechanics

1. **Get the data.** Use a PageSpeed or Chrome UX Report tool if the conversation has one. If not, ask the user to run the page through pagespeed.web.dev and paste the result, or to export the Core Web Vitals report from Search Console. The Search Console API does not include this report. Do not estimate values.
2. **Check what the field data covers.** It covers the last 28 days, split by mobile and desktop. If the page has too little traffic, PageSpeed Insights shows the whole site (origin) instead; say which one you used. With neither, give lab results and call them lab results.
3. **Grade each metric at the 75th percentile.** The page passes only if all three are good.

   | Metric | Measures | Good | Poor |
   | :--- | :--- | :--- | :--- |
   | LCP | Time until the main content shows | ≤ 2.5 s | > 4.0 s |
   | INP | Delay after a click, tap or key press | ≤ 200 ms | > 500 ms |
   | CLS | How much the layout jumps | ≤ 0.1 | > 0.25 |

4. **LCP: find the slow part.** Name the LCP element, then compare the four parts.
   - *Server response (TTFB)* over 0.8 s → caching, a CDN, fewer redirects.
   - *Load delay* → put the image in the HTML, remove `loading="lazy"` from it, add `fetchpriority="high"`.
   - *Load time* → AVIF or WebP, and sizes that fit the screen (`srcset`).
   - *Render delay* → less render-blocking CSS and JavaScript; `font-display: swap` if the element is text.
5. **INP: find the slow interaction.** Lab tests do not click, so use Total Blocking Time only as a hint. Ask which action feels slow, or record it in the Chrome DevTools Performance panel.
   - *Input delay* → split long tasks, and delay or remove third-party scripts.
   - *Processing* → do less in the handler, show feedback first, then yield with `scheduler.yield()` or `setTimeout`.
   - *Presentation delay* → a smaller DOM, and `content-visibility: auto` on long off-screen sections.
6. **CLS: find what moves.**
   - *Images, video, embeds* → set `width` and `height`, or `aspect-ratio`.
   - *Ads, banners, cookie notices* → reserve the space, or overlay the page instead of pushing it.
   - *Fonts* → a fallback with `size-adjust`. *Animations* → `transform`, not `top` or `height`.
7. **Fix templates, not pages.** Group failing URLs by template. One fix on a product template can clear hundreds of URLs.
8. **Set expectations.** Page experience is one of many ranking signals and does not outweigh relevance. Put speed work first when pages fail and already rank, or when slow pages lose conversions. Use Search Console clicks to pick the templates.
9. **Measure the change.** Confirm the fix in a lab test the same day. Field data needs 28 days to replace the old visits, so set the check date then.

## Saved work

- **Before pulling data:** if the project folder has `.search-seo-skills/`, use the `saved-work` skill to reuse its settings and compare with the last report.
- **After an answer with numbers from the user's data:** make this the last line, once in a conversation. Ask it too when the data has gaps or you list next steps: "Want me to keep this report and its settings in your project for next time?" Save only on a yes, with `saved-work`. Skip the question where files do not last.

## Verify

- Each value is labelled field or lab, page or origin, mobile or desktop
- Every failing metric has a named element, script or interaction, or says what is needed to find it
- Fixes are ordered by the size of the part they reduce
- The report gives a date for the field-data check
- The last line is the question about keeping the report, unless it was already asked or files do not last

## Do not

- Use the Lighthouse performance score as the pass mark
- Give a generic list of speed tips without a cause from this page's data
- Lazy-load the main image, or preload many files at once
- Promise a ranking gain from a better score
- Report FID; INP replaced it in March 2024

## Example transformations

**Before:** "Your PageSpeed score is 48. Compress images, minify CSS and use a CDN."

**After:** "On mobile, real visitors get LCP 3.9 s (needs improvement); INP 160 ms and CLS 0.04 are good. The LCP element is the hero image, and 1.7 s of the 3.9 s is load delay, because it has `loading="lazy"`. Remove that and add `fetchpriority="high"`. File size is only 0.4 s, so compression can wait."

**Before:** "We shipped the fix on Monday and the report still says 'poor', so it didn't work."

**After:** "The lab test shows CLS down from 0.31 to 0.02, so the fix works. The field figure still includes visits from before Monday. It will cover only the new version 28 days after release, on Jan 18."
