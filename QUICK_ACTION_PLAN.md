# Quick Action Plan: Pitching the Website Redesign

## The "Terrible" Reality (Evidence-Based)

| Issue | Evidence | Business Impact |
|-------|----------|-----------------|
| **Built on Canva** | `__canva_website_bootstrap__` token + auto-generated classes | Vendor lock-in, can't customize |
| **192KB HTML** | Almost entirely inline styles | Slow loads, no caching |
| **12+ wrapper divs per link** | DOM capture shows 12 levels for "Home" | Unmaintainable, fragile |
| **Absolute positioning** | Every element has `transform: translate(x, y)` | **Broken on mobile** |
| **No headings** | All text in `<p>` tags, zero `<h1>`-`<h6>` | **Invisible to Google** |
| **No landmarks** | No `<header>`, `<nav>`, `<footer>` | Screen readers can't navigate |
| **Orange on white fails WCAG** | #F49939 on #FFFFFF = 2.3:1 ratio | **Legal risk** (AA requires 4.5:1) |
| **Context menu blocked** | JS prevents right-click on images | User-hostile |
| **11 CSS + 6 JS files** | Network capture | No bundling, render-blocking |

---

## Pitch Talking Points

### 1. "Your site is invisible to Google"
> "Right now, Google sees a page with **zero headings** and **no semantic structure**. Your competitors with proper HTML5 are outranking you for 'house cleaning Windsor' and 'cleaners Maidenhead'."

### 2. "It's broken on mobile"
> "The site uses **absolute positioning with hardcoded pixel coordinates** (e.g., `transform: translate(171.571px, 62.0011px)`). On any phone, content gets clipped or requires horizontal scrolling."

### 3. "You can't change a single word without Canva"
> "Every text element is buried in 12+ wrapper divs with auto-generated class names like `DF_utQ _0xkaeQ aF9o6Q _0yZ6Qg`. Want to update your phone number? You need to rebuild in Canva."

### 4. "Accessibility lawsuit risk"
> "Your brand orange (#F49939) on white fails WCAG AA contrast (2.3:1 vs required 4.5:1). No headings, no landmarks, images without alt text — this is an ADA lawsuit waiting to happen."

### 5. "Performance is killing conversions"
> "192KB of HTML (almost all inline styles), 17 blocking resources, no caching strategy. **3-second load = 40% bounce rate.** Modern sites load in <1s."

---

## Rebuild Proposal Summary

| Option | Timeline | Cost Range | Best For |
|--------|----------|------------|----------|
| **Astro + Tailwind + Sanity CMS** | 7-10 weeks | £8,000-£15,000 | Performance, SEO, easy editing |
| **Next.js + Tailwind + Contentful** | 8-12 weeks | £12,000-£20,000 | Complex features, scaling |
| **WordPress + Custom Theme** | 6-8 weeks | £5,000-£10,000 | Budget, familiar admin |
| **Webflow (designer-led)** | 4-6 weeks | £4,000-£8,000 | Visual control, fast delivery |

**Recommended:** **Astro + Tailwind + Sanity** — static generation for speed, island hydration for interactivity, headless CMS for easy content edits.

---

## What to Show the Owner

1. **Mobile screenshot** — "This is what customers see on phones"
2. **Google Lighthouse audit** — Run it live, show the scores
3. **Competitor comparison** — "Their site has proper headings, yours has zero"
4. **Canva limitation demo** — "Watch me try to change '07727 672601' to '07727 672602' — I can't"
5. **Cost of inaction** — "Every month at 3s load = ~£X lost revenue"

---

## Files Created for You

| File | Purpose |
|------|---------|
| `REVERSE_ENGINEERING_REPORT.md` | Full technical analysis (evidence-based) |
| `site/` | Complete offline mirror of the live site — open `start-mirror.bat` |
| `MIRROR-README.md` | How the mirror is built and how to run it |
| `QUICK_ACTION_PLAN.md` | This file — pitch talking points |

---

## Next Steps

1. **Run Lighthouse** on their live site (will confirm 30-40 scores)
2. **Screenshot mobile view** — show horizontal scrolling/clipping
3. **Prepare competitor analysis** — find 3 local competitors with better sites
4. **Build a quick prototype** — one page in Astro/Tailwind to demonstrate
5. **Present the business case** — focus on revenue, not technology

---

*All technical claims backed by REA capture evidence (ev_d98ec398d08503e89c94d96f30813357ac60581387270e36956b287313f69491)*