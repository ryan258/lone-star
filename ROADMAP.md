# Roadmap

Current status as of **2026-12-21**: the multi-page Hugo site builds cleanly (`hugo v0.171.2+withdeploy`, 20 pages), `sh scripts/check.sh` passes (10 open Jeff placeholders + placeholder `baseURL` warning), and a staging preview is live on GitHub Pages at `https://ryan258.github.io/lone-star/` (`noindex`, `Disallow: /`).

## Completed

- **Core site & SEO**: `baseof.html` (share image precedence: page folder photo, then `image` param, then home hero), `home.html`, `page.html`, `section.html`, `worksheet.html`, `404.html`, responsive WebP `img.html` partial (with EXIF `AutoOrient`), inlined minified `site.css` (forest green, warm cream, burnished gold buttons, system old-style serif stack), fingerprinted `worksheet.css`, updated `favicon.svg` and `theme-color` (`#1c2b21`), `LocalBusiness` (`HomeAndConstructionBusiness`) JSON-LD on every page, `Service` JSON-LD on `/barn-doors/`, `BreadcrumbList` on inner pages, Open Graph / Twitter cards (with `canonical` and `og:url` suppressed on `404.html`), `sitemap.xml`, `layouts/robots.txt` (with `Sitemap:` in prod, `Disallow: /` in staging), native `<details>` navigation (`Barn doors`, `Other work` dropdown marked `aria-current="true"` on signs/pets/crosses, `Gallery` → `/work/`, and `About`; collapses to the mobile menu below `60em`), and empty `alt=""` on `/work/` project card thumbnails so screen readers don't announce card titles twice.
- **Home & product pages**: trimmed `/` (hero, 2 workshop photos with top-edge hardware crop on the second, 3 side-line product cards, shortened verbatim review, 4 single-line steps, Messenger CTA) plus `/barn-doors/` (with quote form), `/signs/`, `/pet-silhouettes/`, `/crosses/`, `/measure/`, `/about/`, `/quote/`, `/thanks/` (`noindex`, excluded from sitemap). Unused `params.review.rating` removed and `params.review.text` aligned to the verbatim quote in `hugo.toml`.
- **Portfolio**: `/work/` with 5 project bundles (`arched-rails`, `split-x`, `pine`, `state-signs`, `deer`), `project-detail.html` partial, and `publishResources = false` so raw originals are not shipped. Duplicate `assets/img/gallery/` copies (3.5 MB) and fallback removed. All 15 source photos in `assets/img/` and `content/work/` converted to web-optimized WebP (metadata stripped, max 1600px wide); `og:image` remains `1200x630` JPEG for social preview compatibility.
- **Door planning tools**: `/door-guide/` (6-photo comparison via `comparison` shortcode) and `/doorway-worksheet/` (printable SVG doorway measurement sheet with `worksheet.css`).
- **Customer stories & tooling**: `{{< jeff "..." >}}` shortcode (server-only highlight, stripped in production, build warnings), `{{< shop-review >}}` shortcode, and approval-gated `[story]` front matter documented in `docs/customer-stories.md`. GitNexus code-intelligence instructions and skills live in `AGENTS.md`, `CLAUDE.md`, and `.claude/skills/gitnexus-*` (local `.gitnexus/` index ignored via `.git/info/exclude`).
- **Staging & CI**: `.github/workflows/pages.yml` builds and deploys to GitHub Pages with `HUGO_PARAMS_STAGING=true`; `layouts/_markup/render-link.html` prefixes root-relative Markdown links for subpath hosting.
- **Automated verification**: `scripts/check.sh` and `scripts/check-guide.sh` covering empty and active `formAction`/`phone` builds, `robots.txt` `Sitemap:`, `404.html` metadata suppression, `"Other work"` nav `aria-current="true"`, fingerprinted `worksheet.css`, hero-only eager loading, required tags/SEO, unique titles, single `h1`, dead internal links, image dimensions (≤ 1600px, space-safe loop) and `alt` text, placeholder stripping, stray files (`.DS_Store`, `notes.txt`), EXIF orientation 6 fixture, and subpath staging build checks.

## Next: Pre-launch blockers

- [ ] **Collect Jeff's facts** (10 open `{{< jeff "..." >}}` placeholders):
  - `/about/` (1): Jeff's story and where the Lone Star name comes from
  - `/barn-doors/` (5): wood species/sealing, single/double price ranges, hardware supply/finishes, lead time, delivery/install details
  - `/signs/` (2): sizes/prices, custom states/wording
  - `/pet-silhouettes/` (1): sizes/prices
  - `/crosses/` (1): sizes/prices
- [ ] **Configure `hugo.toml` for production**: set real `baseURL`, `formAction` (Formspree or similar), and `phone` (and `email` if used).
- [ ] **Visual & Lighthouse audit of multi-page templates**: verify mobile/desktop layouts and scores on home, `/barn-doors/`, `/work/`, a project page, `/door-guide/`, `/measure/`, and `/doorway-worksheet/` (including print preview). The initial one-page build scored 92–95 mobile / 100×4 desktop; re-run for the multi-page site.
- [ ] **End-to-end form test**: once `formAction` is configured, submit a test quote and verify redirect to `/thanks/`.

## Deferred / minor cleanup

- **Approved customer stories**: add `[story]` blocks in `content/work/<slug>/index.md` once Jeff confirms specific jobs and customer permission (see `docs/customer-stories.md`).
