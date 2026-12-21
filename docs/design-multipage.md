# Lone Star Rustic Designs: multi-page design (2026-12-20)

> **Status:** Implemented (2026-12-20). See [`README.md`](../README.md) for current usage and [`ROADMAP.md`](../ROADMAP.md) for pre-launch items and deferred cleanup.

Builds on `docs/design.md`. Ryan picked "Search + portfolio".

## Intent
Bring in more barn door quote requests from Google, and give Jeff's Facebook posts real
pages to link to. Jeff should only have to fill in blanks, never write pages.

## Pages
| URL | Job |
|-----|-----|
| `/` | Editorial home: hero, 2 workshop photos (feature + cropped hardware detail), 3 side-line products (`signs`, `pet-silhouettes`, `crosses`), short review, 4 steps, Messenger CTA |
| `/barn-doors/` | Money page: styles, stains, sizes, hardware, what affects price, FAQ, `Service` JSON-LD, quote form |
| `/signs/`, `/pet-silhouettes/`, `/crosses/` | One page per side-line product: photos, sizes, how to order |
| `/work/` + `/work/<project>/` | Portfolio. Each project is a folder of photos and a short Markdown file (optional approved `[story]`) |
| `/door-guide/` | Side-by-side comparison of 3 door styles and 3 wood tones (`comparison` shortcode) |
| `/measure/` | How to measure for a barn door (general rules; Jeff confirms before building) |
| `/doorway-worksheet/` | Printable doorway measurement sheet with SVG diagram (`worksheet.html` + `worksheet.css`) |
| `/about/` | Jeff and the shop (`shop-review` shortcode) |
| `/quote/` | Dedicated quote form |
| `/thanks/` | Shown after the form is sent (`noindex`) |
| `404` | Not-found page linking home and to the quote page |

## Goals
- Every page: unique title and description, canonical URL, one `h1`, in the sitemap (except `/thanks/` and 404).
- Shared header nav (`main` menu: `Barn doors`, `"Other work"` `<details>` dropdown for signs, pets, and crosses from `hugo.toml`, `Gallery` → `/work/`, and `About`; native `<details>` menu below `60em`, no JS) and flattened footer repeating `main`.
- LocalBusiness JSON-LD on every page; `Service` JSON-LD on `/barn-doors/`; BreadcrumbList on inner pages.
- Adding a project = new folder under `content/work/` with photos + `index.md`.
- Facts only Jeff knows (prices, lead time, delivery/install, hardware) are marked placeholders:
  visible in `hugo server`, invisible in the production build, listed as build warnings.
- Keep mobile Lighthouse ≥ 90 Performance and 100 Accessibility/Best Practices/SEO on every page type.

## Non-goals
Shop/checkout, blog, CMS, per-city landing pages (Google treats near-identical town pages
as spam), analytics.

## Anti-goals
Invented facts (prices, install service, locations of past jobs), TODO text on the live site,
a theme or JS dependency.

## Approaches
1. **Hugo sections + Markdown pages with one shared base layout (picked).** New page = new file.
2. Keep everything in `hugo.toml` params: no Markdown, but long copy in TOML is painful to edit.
3. A theme with built-in portfolio: faster start, but brings upkeep and its own look.

## Decided
- Layouts: `baseof.html` (head, header, footer; `og:image` uses first folder photo, else `image` param, else home hero; suppresses `canonical` and `og:url` on `404`; marks `"Other work"` dropdown `aria-current="true"` on child pages; adds `noindex` when `params.staging` is set), `home.html`, `page.html` (all single pages and projects), `section.html` (`/work/`), `worksheet.html` (`/doorway-worksheet/`, fingerprinted `worksheet.css`), `404.html`, `robots.txt` (`Sitemap:` in prod, `Disallow: /` in staging), `_markup/render-link.html` (prefixes root-relative Markdown links with `relURL` for subpath staging).
- Partials: `img.html` (responsive WebP + `AutoOrient`), `quote-form.html` (used on `/barn-doors/` and `/quote/`; adds `_next` → `/thanks/` and planning resource links), `project-detail.html` (bundle photo gallery and approved customer story).
- Shortcodes: `jeff` (`{{< jeff "what's missing" >}}`), `comparison` (resolves photos for `/door-guide/`), `shop-review` (renders `params.review`).
- Side-line product pages carry `cardTitle`, `image`, `imageAlt`, and `weight` for the home page's 3-column "More from Jeff's workshop" section; `/work/` project cards use `alt=""` on thumbnails so screen readers announce each card link title once.
- Styling: forest green (`#1c2b21`), warm cream (`#f4ebdf`), gold (`#c9a45a`), burnished gold button gradient, brass links on cream (`#7d5e27`, WCAG AA contrast), and a zero-download system old-style serif stack (`--serif`).
- `content/work/_index.md` sets `[cascade.build] publishResources = false` so raw photo originals are not copied into `public/work/`.
- Source photos live as web-optimized `.webp` files in `assets/img/` and the 5 project bundles under `content/work/` (`arched-rails`, `split-x`, `pine`, `state-signs`, `deer`), titled only by what the photo shows (no city or date claims). `og:image` stays `1200x630` JPEG for social crawler compatibility.

## Left to the builder
Copy wording, project groupings, nav labels, measuring-guide wording (standard barn door rules).
