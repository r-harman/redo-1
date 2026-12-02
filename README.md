# Oranges & Lemons — Website Mirror

A complete offline copy of [oranges-lemons.co.uk](https://oranges-lemons.co.uk/), captured page-by-page (including the hidden `/why-go-pro` page) with all CSS, fonts, photography and icons. Built as a reference for a redesign pitch.

## Pages

| Page | Path |
|------|------|
| Home | `site/index.html` |
| Our Story | `site/our-story/index.html` |
| Regular Cleans | `site/regular-cleans/index.html` |
| One-Off Cleans | `site/one-off-cleans/index.html` |
| Why Go Pro | `site/why-go-pro/index.html` |
| Let's Start | `site/start/index.html` |

## Run it

Double-click `start-mirror.bat`, or:

```powershell
cd site
python -m http.server 8080
```

Then open <http://localhost:8080/>. Opening `site/index.html` directly also works — every link and asset path is relative.

## Docs

- [`MIRROR-README.md`](MIRROR-README.md) — how the mirror was captured, verification results, known limitations
- [`REVERSE_ENGINEERING_REPORT.md`](REVERSE_ENGINEERING_REPORT.md) — technical analysis of the live site
- [`QUICK_ACTION_PLAN.md`](QUICK_ACTION_PLAN.md) — pitch talking points and rebuild options

## Hosting on GitHub Pages

The site lives in `site/`. In **Settings → Pages**, choose *Deploy from a branch*, branch `main`, folder **`/site`**.

## Note

Captured for design/pitch reference only. All content and imagery belong to Oranges & Lemons.
