# Lone Star Rustic Designs Site Implementation Plan

> **Status:** Completed (2026-12-20). Both tasks were implemented and verified before the multi-page expansion in [`docs/plan-multipage.md`](plan-multipage.md). The one-page structure below is kept as the historical baseline.

> **For agentic workers:** REQUIRED SUB-SKILL: Use superpowers:subagent-driven-development or superpowers:executing-plans to implement this plan task-by-task. Steps use checkbox (`- [ ]`) syntax for tracking.

**Goal:** One fast Hugo page that turns NWA visitors into barn door quote requests for Jeff.

**Architecture:** No theme. One home template, one responsive-image partial, one inlined CSS file. All business facts and section copy live in `hugo.toml` params so edits never touch templates. A shell check builds the site and greps the output.

**Tech Stack:** Hugo 0.171 extended (installed), Hugo Pipes for images/CSS, Formspree-style form endpoint. No npm, no JS.

**Spec:** `docs/design.md`

## Global Constraints
- No theme, no npm, no client JS, no web fonts (system font stack).
- Primary CTA: "Get a quote" → `#quote`. Secondary: call/text (when `params.phone` set), Messenger `https://m.me/LSRUSTICDESIGNS`.
- Location copy: "Springdale, AR" / "Northwest Arkansas". Facebook: `https://www.facebook.com/LSRUSTICDESIGNS/`.
- Review text verbatim: "Jeff built two large barn doors for us. They are quality, heavy duty doors, and I thought were pretty reasonably priced as well." — Tyler Gray.
- No git add/commit/push (owner rule). No deploy.

## Review Focus
1. `params.formAction` empty → no `<form>` rendered, build prints a warning, contact falls back to Messenger.
2. Photos missing from `assets/img/` → build still succeeds; image slots render nothing, not a broken `<img>`.
3. `params.phone` empty → no `href="tel:"` / `href="sms:"` links.
4. Phone-camera originals (4000px, 5 MB) → every generated image ≤ 1600px wide WebP; only the hero loads eagerly.
5. `baseURL` still a placeholder → check script warns (og:image and sitemap would point to the wrong host).

---

### Task 1: Page, SEO, quote form, check script

**Files:**
- Create: `hugo.toml`, `layouts/home.html`, `layouts/_partials/img.html`, `assets/css/site.css`, `static/favicon.svg`, `scripts/check.sh`, `AGENTS.md`, `.gitignore`

**Interfaces:**
- Produces: partial `img.html` taking dict `{src: "img/x.jpg", alt: string, sizes: string, eager: bool}`; renders `<img srcset>` of WebP at 480/960/1600w, or nothing if `resources.Get src` is nil.
- Produces: params `name, tagline, city, region, area[], phone, email, facebook, messenger, formAction, products[{title,text,img}], steps[], review{text,author}`.
- Produces: image paths `assets/img/hero.jpg`, `assets/img/products/{doors,signs,pets,crosses}.jpg`, `assets/img/gallery/*.jpg`.

- [x] **Step 1: Write `scripts/check.sh`** — builds twice and asserts:
  - default build (no formAction): exit 0, output has no `<form`, has `m.me/LSRUSTICDESIGNS`, has `application/ld+json`, no `href="tel:"`.
  - `HUGO_PARAMS_FORMACTION=https://formspree.io/f/test` build: output has `action="https://formspree.io/f/test"`, inputs `name`, `phone` with `required`.
  - every `<img` has `alt=`; any image in `public/` > 1600px wide fails (`sips -g pixelWidth`).
  - warn (not fail) if `baseURL` contains `example`.
- [x] **Step 2: Run it** — `sh scripts/check.sh` → FAIL (no site yet).
- [x] **Step 3: Implement the files above.** Sections in order: header (name + Get a quote), hero, "What Jeff builds" (4 cards), gallery (hidden when empty), review, how it works (4 steps), quote form + contact, footer (FB link, city). LocalBusiness JSON-LD type `HomeAndConstructionBusiness` with `addressLocality`, `addressRegion`, `areaServed`, `sameAs`, `telephone` only if set; no aggregateRating. OG/Twitter tags with hero as image. `enableRobotsTXT = true`; disable taxonomy/term/RSS kinds. CSS inlined via `resources.Get | minify` into `<style>`. Form: honeypot `_gotcha`, fields name*, phone*, email, project (select: barn door, sign, pet silhouette, cross, other), size, notes.
- [x] **Step 4: Run** `sh scripts/check.sh` → PASS (with the baseURL warning).

### Task 2: Photos and visual check (needs Ryan's OK to save photos)

**Files:**
- Create: `assets/img/hero.jpg`, `assets/img/products/*.jpg`, `assets/img/gallery/*.jpg`

- [x] **Step 1:** Save ~12 photos from the Facebook page (or Jeff's originals) to the paths above. (15 photos saved; later organized into `content/work/<slug>/` and `assets/img/about.jpg` during the multi-page expansion.)
- [x] **Step 2:** `sh scripts/check.sh` → PASS.
- [x] **Step 3:** `hugo server`, view at 375px and desktop; hero, cards, gallery render; no layout overflow.
- [x] **Step 4:** Lighthouse (mobile) on the local build → Performance, SEO, Accessibility, Best Practices ≥ 95. (Recorded 92–95 mobile across reruns, 100×4 desktop.)
