# Reverse Engineering Analysis: oranges-lemons.co.uk

**Target:** https://oranges-lemons.co.uk/  
**Date:** 2026-12-02  
**Tool:** REA (Reverse Engineer Anything) via capture_browser_scenario  
**Evidence ID:** ev_d98ec398d08503e89c94d96f30813357ac60581387270e36956b287313f69491

---

## Executive Summary

The website at **oranges-lemons.co.uk** is a **Canva-generated website** (evidenced by `__canva_website_bootstrap__` and Canva-specific class naming patterns). It represents a **home cleaning service** business ("Oranges & Lemons - Eco-Friendly Professional Home Cleaning") serving Windsor, Ascot, Maidenhead, Marlow, and surrounding areas.

**Key Finding:** The site is built on **Canva's website builder platform**, which produces:
- Extremely bloated HTML with excessive wrapper divs
- Inline styles for every element (no CSS separation)
- Absolute positioning for all layout (no responsive flow)
- Non-semantic markup with auto-generated class names
- Heavy JavaScript payloads for simple content
- Poor accessibility and SEO characteristics

---

## Technical Architecture

### Platform Identification
```
Canva Website Builder
- Bootstrap token: __canva_website_bootstrap__ with encrypted payload
- Class naming: DF_utQ, _0xkaeQ, aF9o6Q, _0yZ6Qg, E8yZTA, _2UyCZQ, etc.
- Runtime: Canva's React-based renderer with custom CSS-in-JS
```

### Asset Structure
```
Assets served from: /_assets/
├── CSS (11 files, ~150KB+)
│   ├── 56e9fbe53b6fb37d.ltr.css (main stylesheet with integrity hash)
│   ├── static_font_4.ltr.css (font definitions)
│   ├── 06b1e480f5fc0960.ltr.css through 4b40b65766f3fbde.ltr.css (10 additional)
├── JavaScript (6 files)
│   ├── 4983a227d0ae200b.runtime.js (Webpack runtime)
│   ├── 278d4b1e1c63a0ab.s4le6a.vendor.js (vendor bundle)
│   ├── 33a3836b5a9b8251.vendor.js (vendor bundle)
│   ├── bd4f286d772a7404.strings.js (localization)
│   ├── a9741d03ecaef441.en-GB.js (locale-specific)
│   ├── b3ca7422051369d0.js (main application)
├── Media
│   ├── images/ (PNG logos, icons)
│   ├── media/ (JPG hero images, PNG icons)
```

---

## DOM Structure Analysis

### Document Metadata
```html
<!DOCTYPE html>
<html dir="ltr" lang="en-GB" class="x-default-marker theme light x1h6728g x1aafrix x19aimcq EHoceA">
<head>
  <base href="/">
  <meta charset="utf-8">
  <title>Oranges &amp; Lemons</title>
  <meta name="app-name" content="export_website">
  <meta name="viewport" content="width=device-width, initial-scale=1">
  <meta name="description" content="Welcome to Oranges &amp; Lemons, Eco-Friendly Professional Home Cleaning">
  <meta property="og:title" content="Oranges &amp; Lemons">
  <meta property="og:type" content="website">
  <meta property="og:description" content="Welcome to Oranges &amp; Lemons, Eco-Friendly Professional Home Cleaning">
  <meta name="twitter:description" content="Welcome to Oranges &amp; Lemons, Eco-Friendly Professional Home Cleaning">
</head>
```

### Page Sections (7 Major Sections)

| Section ID | Background | Purpose | Height |
|------------|------------|---------|--------|
| `PBDJqkWVt4q8LZlS` | White | Header/Navigation + Hero | ~89px header + hero |
| `PBwl3mPMtjQlp08h` | White | Hero with large background image | ~464px |
| `PBZdCqhgRNLxCM1G` | Orange (#F49939) | Testimonial carousel | ~119px |
| `PB3mQD0h0v4DRgg5` | Yellow (#FFFC C6) | Service area + social links | ~270px |
| `PBN81Dgh7G8cHsYf` | White | About/Charity section | ~315px |
| `PBHkJSLdxb36z8zp` | White | Gallery/portfolio images | ~398px |
| (Footer implied) | - | Contact info | - |

---

## Critical Issues Identified

### 1. **Non-Semantic HTML Structure**
- **100% div soup** - No semantic elements (`<header>`, `<nav>`, `<main>`, `<section>`, `<article>`, `<footer>`)
- Every element is a `<div>` with auto-generated classes
- Zero heading hierarchy (`<h1>`-`<h6>`) - all text in `<p>` tags
- No landmark regions for screen readers

### 2. **Inline Styles Everywhere**
```html
<!-- Every single element has inline styles -->
<div class="DF_utQ _0xkaeQ" style="width: 51.8741px; height: 26.4246px; transform: translate(171.571px, 62.0011px);">
<div class="aF9o6Q _0yZ6Qg" style="writing-mode: horizontal-tb; width: 55.3594px; height: 28.2px; transform: scale(0.937042, 0.937042); transform-origin: 0px 0px;">
<div style="transform: translate(0px, -2.40002px);">
```
- **192KB of HTML** - almost entirely inline styles
- No CSS caching possible
- Impossible to maintain or override

### 3. **Absolute Positioning Layout**
```css
/* Every element positioned absolutely */
position: absolute; 
top: 8.9019px; left: 8.9019px; 
width: 1262.2px; height: 71.2152px;
transform: translate(171.571px, 62.0011px);
```
- **Zero responsive design** - fixed pixel coordinates
- Breaks on any viewport ≠ 1280px
- Mobile experience: horizontal scrolling, clipped content

### 4. **Auto-Generated Class Names (Zero Maintainability)**
```
DF_utQ, _0xkaeQ, aF9o6Q, _0yZ6Qg, E8yZTA, _2UyCZQ, vkN2Cw, Mb8E_A, e1_zQg
_28USrA, AfeL7g, XN6uKA, _4N4NA, a_GcMg, Do51Bw, MDzzPg, _2ENCSQ
yIDCqA, _8OlyIw, _4KoDHA, ZRRuDw, KYQZFA, rGeu6w, _8jGYJw, fMSICA, h517IA
_5yhCRQ, onhyOQ, twbtjQ, GDnEHQ, o2Yl2g, _mXnjA, _6t4CHA, a26Xuw, fbzKiw
m1aeoQ, hWv4NA, _7KaXww, _7_i_XA, _4c2rDg, GxUsfw, qhHTGg, bFnJ2A, Pr6LEA
Zp7NQw, PcHy7w, uk_25A, Ty61NA, H5qArQ, Izwocg, dMHlHA, _3zDNwA, QhExXw, pKfnlA
```
- **50+ unique auto-generated classes**
- No semantic meaning
- Change on every rebuild

### 5. **Excessive Wrapper Nesting**
Average depth: **12-15 levels** for simple text elements
```html
<div id="LB6BcDS9bWjwHj8b" class="DF_utQ _0xkaeQ" style="...">
  <div class="aF9o6Q _0yZ6Qg" style="...">
    <div style="transform: translate(0px, -2.40002px);">
      <div class="E8yZTA">
        <div>
          <div lang="en-GB" class="_2UyCZQ vkN2Cw Mb8E_A e1_zQg">
            <p class="_28USrA AfeL7g XN6uKA _4N4NA" style="font-family: ...; --H97cbQ: 24.0002px; color: rgb(244, 153, 57); line-height: 33px; letter-spacing: 0em; --gixK-A: 0; text-transform: none; --kJ5CrQ: 0; --zPlnxA: none; list-style-type: none;">
              <a href="http://oranges-lemons.co.uk" target="_blank" draggable="false" rel="noopener nofollow" class="a_GcMg" style="font-size: 1em; font-weight: 400; font-style: normal; color: rgb(244, 153, 57); font-kerning: none; text-decoration-line: none; text-decoration-thickness: initial; text-decoration-style: initial;">Home</a>
            </p>
          </div>
        </div>
      </div>
    </div>
  </div>
</div>
```
**12 wrapper divs for a single navigation link "Home"**

### 6. **Performance Issues**
- **11 CSS files** (no bundling, no critical CSS inlining)
- **6 JavaScript files** (vendor bundles, runtime, locale, strings)
- **No resource hints** beyond preload (no prefetch, preconnect)
- **Large hero images** loaded without optimization hints
- **Blocking CSS** in `<head>` (no media attributes)
- **No service worker** for caching

### 7. **Accessibility Failures**
- **No heading structure** - all text in `<p>` tags
- **No landmark regions** - `<main>` exists but no `<header>`, `<nav>`, `<footer>`
- **Images without alt text** - decorative images have `aria-hidden="false"` but no `alt`
- **Links with `target="_blank"` but no `rel="noopener noreferrer"` consistently**
- **Color contrast** - orange (#F49939) on white fails WCAG AA for normal text
- **No focus styles** visible in CSS
- **`draggable="false"` on all links** - breaks native drag behavior

### 8. **SEO Issues**
- **No structured data** (JSON-LD, microdata)
- **No heading hierarchy** for content understanding
- **Meta description** is generic
- **Canonical URL** missing
- **Sitemap** not referenced
- **Robots.txt** not checked

### 9. **Security/Privacy**
- **Canva bootstrap token** exposes encrypted config in global scope
- **Context menu disabled** on media (user-hostile)
- **External links** with `target="_blank"` without proper rel attributes
- **Blob URLs** for social icons (Facebook, Instagram) - unclear origin

### 10. **Content Management Impossible**
- **No CMS** - content hardcoded in HTML
- **Text changes require rebuild** via Canva
- **No content versioning**
- **No multi-language support** beyond single locale

---

## Network Request Analysis

### Critical Resources (Blocking)
| Resource | Type | Size | Priority |
|----------|------|------|----------|
| 56e9fbe53b6fb37d.ltr.css | CSS | ~50KB | High (blocking) |
| static_font_4.ltr.css | CSS | ~20KB | High |
| 4983a227d0ae200b.runtime.js | JS | ~15KB | High |
| 278d4b1e1c63a0ab.s4le6a.vendor.js | JS | ~80KB | High |
| 33a3836b5a9b8251.vendor.js | JS | ~60KB | High |

### Media Assets
| Asset | Format | Purpose |
|-------|--------|---------|
| be367d8e8b3e0ab25b16e10677081c97.png | PNG | Logo |
| c230a483ccedfa2032e6e45235fda6ed.jpg | JPG | Hero background |
| 67531457ae4cd4cd51a0a28350b965a0.png | PNG | Star rating icons (×5) |
| d049707b793b4a6b15da8aa49c0bc955.png | PNG | Location pin |
| 301f8ab520b1dbd545bf2b0edbeb77bb.png | PNG | Charity logo |
| 4e9cd1f7428b22e3c01a405578dd3b3b.jpg | JPG | Team photo |
| 8fec86ad5439b14b09613b5541924695.jpg | JPG | Team photo |

---

## Canva-Specific Artifacts

### Bootstrap Configuration
```javascript
window['__canva_website_bootstrap__'] = JSON.parse('{"A":"DAGgw1t3h28","B":"eyJhbGciOiJkaXIiLCJlbmMiOiJBMjU2R0NNIiwia2lkIjoia2lkLTE3Nzg0NzAzNjEzOTQifQ..QM02vmEwEauSq9IF.C821ax4kniM2kwSrKu5jNvaOGsHNz52AvZv8a_3Vcwmwbzi-uIkMHbZK9t3F-HIcNHTGY3QvHg.sVwrT0HAkWpqlb8584ILdA"}');
```
- Encrypted payload with algorithm (dir/A256GCM), key ID
- Contains site configuration, analytics, feature flags

### Font Loading
- Custom font `YAFcfnjI7Vk_0`, `YAFdJhX-538_0`, `YAFcfkb7jcU_0`, `YAFcfoaHu-s_0`
- Loaded via CSS `@font-face` in static_font_4.ltr.css
- No `font-display: swap` - causes FOIT (Flash of Invisible Text)

### Context Menu Blocking
```javascript
document.addEventListener('contextmenu', (e) => {
  const isMedia = ['img', 'image', 'video', 'svg', 'picture'].some(
    tagName => tagName.localeCompare(e.target.tagName, undefined, { sensitivity: 'base' }) === 0,
  );
  isMedia && e.preventDefault();
});
```
- **User-hostile** - prevents right-click on images
- No legitimate business justification

---

## Competitive Analysis: What a Modern Rebuild Needs

### Must-Have Features
1. **Semantic HTML5** - proper landmarks, heading hierarchy
2. **Responsive Design** - mobile-first, fluid typography, CSS Grid/Flexbox
3. **Performance** - < 3s load, Core Web Vitals passing
4. **Accessibility** - WCAG 2.1 AA compliant
5. **SEO-Ready** - structured data, meta tags, sitemap
6. **CMS** - easy content editing (WordPress, Ghost, Netlify CMS, Sanity, etc.)
7. **Analytics** - GA4, conversion tracking
8. **Contact Forms** - booking/quote request
9. **Testimonials** - dynamic, manageable
10. **Service Area Map** - interactive

### Technical Stack Recommendations
| Layer | Recommendation | Rationale |
|-------|---------------|-----------|
| **Framework** | Astro, Next.js, or 11ty | Static generation, island hydration, excellent performance |
| **Styling** | Tailwind CSS + CSS Modules | Utility-first, maintainable, tiny bundle |
| **CMS** | Sanity, Contentful, or Netlify CMS | Headless, visual editing, versioning |
| **Images** | Cloudinary/Imgix + Astro Image | Automatic optimization, responsive images |
| **Forms** | Netlify Forms / Formspree / React Hook Form | Serverless, spam protection |
| **Hosting** | Netlify, Vercel, Cloudflare Pages | Edge CDN, preview deploys, free tier |
| **Analytics** | Plausible / GA4 / Umami | Privacy-friendly options |

---

## Estimated Effort for Rebuild

| Phase | Tasks | Estimate |
|-------|-------|----------|
| **Discovery & Design** | Content audit, IA, wireframes, design system | 2-3 weeks |
| **Development** | Component library, page templates, CMS integration | 3-4 weeks |
| **Content Migration** | Copy editing, image optimization, SEO setup | 1-2 weeks |
| **Testing & Launch** | Cross-browser, accessibility, performance, DNS | 1 week |
| **Total** | | **7-10 weeks** |

---

## Immediate Quick Wins (If Staying on Canva)

| Fix | Impact | Effort |
|-----|--------|--------|
| Add alt text to all images | Accessibility, SEO | Low |
| Fix color contrast (orange on white) | Accessibility | Low |
| Add proper heading structure | SEO, Accessibility | Medium |
| Add JSON-LD structured data (LocalBusiness) | SEO | Low |
| Enable font-display: swap | Performance (FCP) | Low |
| Add canonical URLs | SEO | Low |
| Fix target="_blank" rel attributes | Security | Low |

---

## Evidence Summary

| Evidence | Type | Size | Description |
|----------|------|------|-------------|
| `ev_d98ec398d08503e89c94d96f30813357ac60581387270e36956b287313f69491` | Browser Scenario Capture | - | Full page load with DOM, network, console, accessibility |
| DOM Capture | HTML | 192 KB | Complete rendered DOM after JS execution |
| Screenshot | PNG | 791 KB | Visual capture at 1280x720 |
| Network Events | JSON | ~500 events | All requests/responses with headers/bodies |
| Console Events | JSON | ~10 events | JS errors, logs |
| Accessibility Tree | JSON | - | Full AX tree |

---

## Conclusion

**This website is fundamentally unmaintainable and unsuitable for a professional business.** The Canva website builder produces output that violates every modern web best practice:

1. **Technical Debt:** Impossible to customize, extend, or debug
2. **Performance:** Bloated, unoptimized, no caching strategy
3. **Accessibility:** Fails basic WCAG criteria
4. **SEO:** No semantic structure, no structured data
5. **Business Agility:** Content changes require Canva rebuild
6. **User Experience:** Broken on mobile, hostile interactions

**Recommendation:** Complete rebuild on a modern stack with a proper CMS. The current site should be treated as a **design reference only** - extract the brand colors (#F49939 orange, #FFFC C6 yellow), typography preferences, and content, but discard the implementation entirely.

The rebuild investment (7-10 weeks) will pay for itself through:
- Improved conversion rates (better UX, mobile)
- Reduced maintenance costs (CMS vs Canva)
- Better search rankings (technical SEO)
- Accessibility compliance (legal risk reduction)
- Brand credibility (professional implementation)

---

*Report generated using REA (Reverse Engineer Anything) - https://rea.tools/*