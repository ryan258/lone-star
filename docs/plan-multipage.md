# Lone Star Multi-page Implementation Plan

> **Status:** Tasks 1–3 complete (2026-12-20), plus `/door-guide/` and `/doorway-worksheet/` added and verified by `sh scripts/check.sh` and `scripts/check-guide.sh`. Task 4 (multi-page visual/Lighthouse audit) and pre-launch items are tracked in [`ROADMAP.md`](../ROADMAP.md).

> **For agentic workers:** REQUIRED SUB-SKILL: Use superpowers:subagent-driven-development or superpowers:executing-plans to implement this plan task-by-task. Steps use checkbox (`- [ ]`) syntax for tracking.

**Goal:** Grow the one-page site into a search-friendly site with product pages, a measuring guide, a portfolio, About, and a quote flow.

**Architecture:** One `baseof.html` holds head, nav and footer; `home.html`, `page.html`, `section.html` and `404.html` fill `main`. Content is Markdown under `content/`; projects are page bundles under `content/work/`. The quote form and image helper are partials; Jeff's missing facts use a `jeff` shortcode.

**Tech Stack:** Hugo 0.171, Hugo Pipes, Markdown. No theme, npm or JS.

**Spec:** `docs/design-multipage.md` (builds on `docs/design.md`)

## Global Constraints
- No theme, npm, client JS or web fonts. Mobile nav uses `<details>`.
- No invented facts: prices, lead time, delivery/install, hardware supply, job locations and dates go through `{{< jeff "…" >}}`.
- Every indexable page: unique `<title>`, meta description, canonical, exactly one `<h1>`, listed in `sitemap.xml`. `/thanks/` is `noindex` and not in the sitemap.
- Header "Get a quote" → `/quote/`. Form posts to `params.formAction` with hidden `_next` = absolute `/thanks/` URL.
- No git add/commit/push. No deploy.

## Review Focus
1. A page with no image of its own → og:image falls back to the home hero; no empty `<img>`.
2. A project folder holding `.DS_Store` or `notes.txt` → ignored, build passes.
3. A `jeff` placeholder left in content → nothing renders in production, build warns, check.sh prints the count.
4. A renamed page leaves a dead internal link → check.sh fails, naming the link.
5. Mobile without JS: the `<details>` menu opens and every nav link works; `#quote` links on inner pages don't dead-end.

---

### Task 1: Shared layout, SEO plumbing, quote partial, placeholder shortcode

**Files:**
- Create: `layouts/baseof.html`, `layouts/page.html`, `layouts/section.html`, `layouts/404.html`, `layouts/_partials/quote-form.html`, `layouts/_shortcodes/jeff.html`, `content/quote.md`, `content/thanks.md`
- Modify: `layouts/home.html` (main only), `hugo.toml` (enable section kind, menus), `assets/css/site.css`, `scripts/check.sh`

**Interfaces:**
- Produces: block `main` filled by each layout; `baseof` reads `.Title`, `.Description`, `.Params.image` (assets path), `.Params.noindex`.
- Produces: partial `quote-form.html` (no args; renders form or Messenger fallback + warning).
- Produces: shortcode `jeff` with one positional arg (what's missing).
- Produces: menu `main` from front matter `menus = "main"` + `weight`.

- [x] **Step 1: Extend `scripts/check.sh`** — for every `public/**/index.html` except `thanks/` and `404.html`: one `<h1`, a `<title>`, a `name=description`, a `rel=canonical`; titles unique across pages; `/thanks/` has `noindex` and is absent from `sitemap.xml`; every `href="/…"` target exists in the build (fail naming the link); no `jeff-todo` in the production build; print `N Jeff placeholders open` from the build warnings.
- [x] **Step 2: Run** `sh scripts/check.sh` → FAIL (no `/quote/` page).
- [x] **Step 3: Implement** the files above. Home keeps hero, cards, review, steps, form; header gains nav + "Get a quote" → `/quote/`. JSON-LD: LocalBusiness with `@id` = home + `#business` on every page; BreadcrumbList on non-home pages.
- [x] **Step 4: Run** `sh scripts/check.sh` → PASS.

### Task 2: Product, measuring and About pages

**Files:**
- Create: `content/barn-doors.md`, `content/signs.md`, `content/pet-silhouettes.md`, `content/crosses.md`, `content/measure.md`, `content/about.md`
- Modify: `hugo.toml` (drop `params.products`), `layouts/home.html` (cards from pages where `.Params.card` is set, by weight, linking to each page), `scripts/check.sh`

- [x] **Step 1: Add to check.sh**: pages `barn-doors signs pet-silhouettes crosses measure about` exist; home links to all four product pages; `/barn-doors/` contains a `<form` when formAction is set.
- [x] **Step 2: Run** → FAIL.
- [x] **Step 3: Write the pages.** Front matter: `title`, `description`, `image`, `card`, `weight`, `menus`. Barn doors: styles seen in Jeff's photos (X-brace, double X, arched top, plank with rails), stains seen (dark, walnut, natural pine), sizing → `/measure/`, `jeff` placeholders for price range, lead time, hardware, delivery/install; quote form. Measure: width = opening + 2 in, height = opening + 1 in, rail ≈ 2× door width, wall space beside the opening ≥ door width, about 6 in above the opening for hardware; "Jeff checks your numbers before he builds."
- [x] **Step 4: Run** → PASS.

### Task 3: Portfolio, door guide, and worksheet

**Files:**
- Create: `content/work/_index.md`, `content/work/<slug>/index.md` + photos, `layouts/_partials/project-detail.html`, `content/door-guide.md`, `layouts/_shortcodes/comparison.html`, `layouts/_shortcodes/shop-review.html`, `content/doorway-worksheet.md`, `layouts/worksheet.html`, `assets/css/worksheet.css`, `scripts/check-guide.sh`
- Modify: `layouts/home.html` (top 3 projects instead of gallery), `layouts/page.html`, `layouts/baseof.html`, `scripts/check.sh`

- [x] **Step 1: Add to check.sh**: `/work/` lists projects; each project page has ≥ 1 `<img`; a temp copy with `.DS_Store` + `notes.txt` in a project folder still builds; `scripts/check-guide.sh` checks `/door-guide/`, `/doorway-worksheet/`, and `Service` JSON-LD on `/barn-doors/`.
- [x] **Step 2: Run** → FAIL.
- [x] **Step 3: Build** 5 projects (`arched-rails`, `split-x`, `pine`, `state-signs`, `deer`) titled by what the photo shows, plus `/door-guide/` and `/doorway-worksheet/`. Duplicate `assets/img/gallery/` copies have been removed, all 15 source photos converted to optimized `.webp`, GitHub Pages staging added (`.github/workflows/pages.yml`), and the home layout, navigation (`Other work` dropdown, `Gallery` → `/work/`, `60em` mobile breakpoint), `hugo.toml` review cleanup (unused `rating` dropped, `text` aligned verbatim), and forest-green / cream / gold palette refreshed.
- [x] **Step 4: Run** `sh scripts/check.sh` → PASS.

### Task 4: Visual and Lighthouse check

- [ ] **Step 1:** `hugo server`; view home, `/barn-doors/`, `/work/`, a project, `/measure/` at 375px and desktop; mobile menu opens without JS.
- [ ] **Step 2:** Lighthouse mobile on home, `/barn-doors/`, a project → Performance ≥ 90, others 100.
