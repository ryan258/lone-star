# Lone Star Rustic Designs: multi-page design (2026-12-20)

> **Status:** Implemented (2026-12-20). See [`README.md`](../README.md) for current usage and [`ROADMAP.md`](../ROADMAP.md) for pre-launch items and deferred cleanup.

Builds on `docs/design.md`. Ryan picked "Search + portfolio".

## Intent
Bring in more barn door quote requests from Google, and give Jeff's Facebook posts real
pages to link to. Jeff should only have to fill in blanks, never write pages.

## Pages
| URL | Job |
|-----|-----|
| `/` | Trimmed home: hero, product cards linking out, top 3 workshop projects, review, steps, quote form |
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
- Shared header nav (`main` menu; native `<details>` menu on mobile, no JS) and footer (`main` + `footer` menus).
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
- Layouts: `baseof.html` (head, header, footer; suppresses `canonical` and `og:url` on `404`, sets `aria-current="true"` on parent section for nested `/work/` pages), `home.html`, `page.html` (all single pages and projects), `section.html` (`/work/`), `worksheet.html` (`/doorway-worksheet/`, fingerprinted `worksheet.css`), `404.html`, `robots.txt` (with `Sitemap:`).
- Partials: `img.html` (responsive WebP + `AutoOrient`), `quote-form.html` (used on home, `/barn-doors/`, and `/quote/`; adds `_next` → `/thanks/` and planning resource links), `project-detail.html` (bundle photo gallery and approved customer story).
- Shortcodes: `jeff` (`{{< jeff "what's missing" >}}`), `comparison` (resolves photos for `/door-guide/`), `shop-review` (renders `params.review`).
- Product pages carry card fields in front matter (`card`, `cardTitle`, `image`, `imageAlt`, `weight`); home cards read them. Project cards use `alt=""` on thumbnails so screen readers announce each card link title once.
- Styling: lime wash (`#ece9e2`), espresso (`#2a1e17`), pine (`#c9a46e`), aged brass (`#7d5e27`, WCAG AA contrast), and a zero-download system old-style serif stack (`--serif`).
- `content/work/_index.md` sets `[cascade.build] publishResources = false` so raw photo originals are not copied into `public/work/`.
- Source photos live as web-optimized `.webp` files in `assets/img/` and the 5 project bundles under `content/work/` (`split-x`, `arched-rails`, `pine`, `state-signs`, `deer`), titled only by what the photo shows (no city or date claims). `og:image` stays `1200x630` JPEG for social crawler compatibility.

## Left to the builder
Copy wording, project groupings, nav labels, measuring-guide wording (standard barn door rules).
