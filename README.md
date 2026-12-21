# Lone Star Rustic Designs

Multi-page Hugo marketing site for Jeff's woodshop in Springdale, Arkansas ([facebook.com/LSRUSTICDESIGNS](https://www.facebook.com/LSRUSTICDESIGNS/)).

Goal: turn Northwest Arkansas homeowners into custom barn door quote requests. Built with hand-written Hugo templates, Hugo Pipes (responsive WebP + minified CSS), and plain Markdown—no theme, no npm, no CMS, no accounts, and no client JavaScript.

## Quick start

Requires [Hugo](https://gohugo.io/) extended (`0.171.2` installed locally). Image dimension assertions in `scripts/check.sh` also use macOS `sips`.

```sh
hugo server          # Preview locally at http://localhost:1313 (shows Jeff placeholders)
sh scripts/check.sh  # Run build, SEO, link, image, and EXIF checks
hugo --minify        # Production build to public/ (hides Jeff placeholders)
```

`.claude/launch.json` defines `hugo` (`:1313`) and `prod` (`:8090`, serving `public/`) preview configurations.

## Site map

| URL | Source | Purpose |
|-----|--------|---------|
| `/` | `layouts/home.html` | Hero, 2 workshop photos (feature + hardware detail), 3 other products, Facebook review, 4 steps, Messenger call to action |
| `/barn-doors/` | `content/barn-doors.md` | Money page: styles, stains, sizing links, pricing factors, FAQ, `Service` JSON-LD, quote form |
| `/signs/` | `content/signs.md` | State cutouts, HOME/LOVE signs, ordering notes |
| `/pet-silhouettes/` | `content/pet-silhouettes.md` | Custom pet profiles on wood slabs |
| `/crosses/` | `content/crosses.md` | Wood-burned (or stained) crosses |
| `/work/` | `content/work/_index.md` | Portfolio index (`publishResources = false` so originals are not copied raw) |
| `/work/<slug>/` | `content/work/<slug>/index.md` | Project bundle with photos (`*.{jpg,jpeg,png,webp}`) and optional approved customer story |
| `/door-guide/` | `content/door-guide.md` | Side-by-side comparison of 3 door styles and 3 wood tones (`comparison` shortcode) |
| `/measure/` | `content/measure.md` | Five-measurement barn door sizing guide and common size table |
| `/doorway-worksheet/` | `content/doorway-worksheet.md` | Printable doorway measurement worksheet with inline SVG diagram (`layouts/worksheet.html`) |
| `/about/` | `content/about.md` | Jeff and the workshop (`shop-review` shortcode) |
| `/quote/` | `content/quote.md` | Dedicated quote request page |
| `/thanks/` | `content/thanks.md` | Form confirmation page (`noindex`, excluded from `sitemap.xml`) |
| `/404.html` | `layouts/404.html` | Not-found page linking to `/quote/` and `/` |

## Configuration

Business copy, contact details, service area, review text, process steps, and the quote form endpoint live in [`hugo.toml`](hugo.toml) under `[params]`:

- `baseURL`: set to the production domain before launch (`og:image`, canonical URLs, `_next`, and `sitemap.xml` depend on it).
- `phone` / `email`: leave empty to hide `tel:`, `sms:`, and `mailto:` links.
- `formAction`: Formspree (or compatible) POST endpoint. When empty, the `<form>` is hidden, the build warns, and Messenger/contact links are shown instead.
- Navigation: the `main` menu is declared in page front matter (`Barn doors`, `Gallery`, `About`); `hugo.toml` adds the `Other work` parent that signs, pets and crosses join with `parent = "other"`. The dropdown and mobile menu (below `60em`) are native `<details>`, with zero JavaScript. The footer repeats the main menu, flattened.

## Content and photos

- **Hero and product photos**: `assets/img/hero.webp`, `assets/img/about.webp`, and `assets/img/products/{doors,signs,pets,crosses}.webp` (all converted to web-optimized WebP, capped at 1600px wide, metadata stripped).
- **Portfolio projects**: add a folder under `content/work/<slug>/` with an `index.md` and photo files (`*.{jpg,jpeg,png,webp}`). Photo filenames become captions and alt text (e.g., `dark-arched-double-barn-doors.webp`). The first matching photo is used as the card cover and `og:image` (rendered as `1200x630` JPEG for social crawler compatibility).
- **Image processing**: [`layouts/_partials/img.html`](layouts/_partials/img.html) applies `images.AutoOrient` (handles sideways phone EXIF photos) and emits responsive WebP `srcset` widths up to `1600px`.
- **Missing facts from Jeff**: wrap unknowns in `{{< jeff "what's missing" >}}`. Placeholders render as yellow callouts in `hugo server`, emit nothing in production builds, and print build warnings counted by `scripts/check.sh`.
- **Customer stories**: see [`docs/customer-stories.md`](docs/customer-stories.md) for the approval-gated `[story]` front matter block.

## Staging on GitHub Pages

Pushes to `main` deploy a staging preview via [`.github/workflows/pages.yml`](.github/workflows/pages.yml) to `https://ryan258.github.io/lone-star/`. The workflow builds with `HUGO_PARAMS_STAGING=true`, which adds `noindex` to all pages and serves `Disallow: /` in `robots.txt`, while leaving `hugo.toml` ready for production. Root-relative Markdown links are prefixed automatically for subpath hosting by [`layouts/_markup/render-link.html`](layouts/_markup/render-link.html).

## Pre-launch checklist

- Set real `baseURL`, `phone` (and `email` if wanted), and `formAction` in `hugo.toml`.
- Resolve the 10 open `{{< jeff "..." >}}` placeholders (run `sh scripts/check.sh` or `hugo --minify --logLevel warn` to list them).
- Confirm visual layout and mobile Lighthouse scores across the multi-page templates.
- See [`ROADMAP.md`](ROADMAP.md) for remaining work and deferred polish.

## Documentation

- [`AGENTS.md`](AGENTS.md) — repo-level operator rules, quick reference, and GitNexus instructions (mirrored in [`CLAUDE.md`](CLAUDE.md) with skills under `.claude/skills/gitnexus-*`)
- [`ROADMAP.md`](ROADMAP.md) — completed work, pre-launch items, and deferred cleanup
- [`docs/design.md`](docs/design.md) & [`docs/plan.md`](docs/plan.md) — initial one-page site design and plan
- [`docs/design-multipage.md`](docs/design-multipage.md) & [`docs/plan-multipage.md`](docs/plan-multipage.md) — multi-page site design and plan
- [`docs/customer-stories.md`](docs/customer-stories.md) — workflow for approved project testimonials
