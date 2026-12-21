# Roadmap

Current status as of **2026-12-20**: the multi-page Hugo site builds cleanly (`hugo v0.171.2+withdeploy`, 20 pages, 69 processed images) and `sh scripts/check.sh` passes with 10 open Jeff placeholders and the placeholder `baseURL` warning.

## Completed

- **Core site & SEO**: `baseof.html`, `home.html`, `page.html`, `section.html`, `worksheet.html`, `404.html`, responsive WebP `img.html` partial (with EXIF `AutoOrient`), inlined minified `site.css`, `LocalBusiness` (`HomeAndConstructionBusiness`) JSON-LD on every page, `Service` JSON-LD on `/barn-doors/`, `BreadcrumbList` on inner pages, Open Graph / Twitter cards, `sitemap.xml`, `robots.txt`, and native `<details>` mobile navigation.
- **Product & info pages**: `/barn-doors/`, `/signs/`, `/pet-silhouettes/`, `/crosses/`, `/measure/`, `/about/`, `/quote/`, `/thanks/` (`noindex`, excluded from sitemap).
- **Portfolio**: `/work/` with 5 project bundles (`split-x`, `arched-rails`, `pine`, `state-signs`, `deer`), `project-detail.html` partial, and `publishResources = false` so raw originals are not shipped.
- **Door planning tools**: `/door-guide/` (6-photo comparison via `comparison` shortcode) and `/doorway-worksheet/` (printable SVG doorway measurement sheet with `worksheet.css`).
- **Placeholder & testimonial guardrails**: `{{< jeff "..." >}}` shortcode (server-only highlight, stripped in production, build warnings), `{{< shop-review >}}` shortcode, and approval-gated `[story]` front matter documented in `docs/customer-stories.md`.
- **Automated verification**: `scripts/check.sh` and `scripts/check-guide.sh` covering empty and active `formAction` builds, required tags/SEO, unique titles, single `h1`, dead internal links, image dimensions (≤ 1600px) and `alt` text, placeholder stripping, stray files (`.DS_Store`, `notes.txt`), and EXIF orientation 6 fixture.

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

- **Remove duplicate `assets/img/gallery/` photos (3.5 MB)**: 9 files are byte-for-byte duplicates of images in `content/work/*/` and `sanding-a-barn-door-in-the-shop.jpg` duplicates `assets/img/about.jpg`. Nothing in `home.html` uses them; `comparison.html` only checks `img/gallery/` as a last fallback after `assets/` and `content/work/*/`.
- **Add `Sitemap:` line to `robots.txt`**: built `robots.txt` currently outputs only `User-agent: *`.
- **Fingerprint `worksheet.min.css`**: `layouts/worksheet.html` links `/css/worksheet.min.css` without content hashing.
- **Tighten minor `scripts/check.sh` gaps**: handle spaces in image filenames, assert `tel:`/`sms:` links render when `params.phone` is set, and assert only hero/lead images load eagerly.
- **Active nav state on nested project pages**: `baseof.html` uses `IsMenuCurrent`, which does not mark `Work` as `aria-current="page"` on `/work/<slug>/`.
- **Clean up `404.html` `og:url`**: currently emits `og:url` even though `canonical` is suppressed on 404 pages.
- **Sticky header anchor offset**: confirm wordmark / `#top` anchor behavior if anchor links are added.
- **Approved customer stories**: add `[story]` blocks in `content/work/<slug>/index.md` once Jeff confirms specific jobs and customer permission (see `docs/customer-stories.md`).
