# Lone Star Rustic Designs — site design (2026-12-20)

> **Status:** Initial one-page design (completed). Extended into the current multi-page site documented in [`docs/design-multipage.md`](design-multipage.md) and [`README.md`](../README.md).

## Intent
Turn Northwest Arkansas homeowners into barn door quote requests for Jeff, and give
his Facebook posts (facebook.com/LSRUSTICDESIGNS) a real link to point at.

## Facts (from the Facebook page, 2026-12-20)
- Springdale, AR. Maker: Jeff. 251 followers, 90% recommend (7 reviews).
- Main product: custom barn doors. Side line: state-shaped HOME/LOVE signs,
  pet silhouettes on wood slabs ("different sizes available"), wood-burned crosses
  (built, sanded, burned, spar urethane; can be stained instead of burned).
- Review: Tyler Gray, "Jeff built two large barn doors for us. They are quality,
  heavy duty doors, and I thought were pretty reasonably priced as well."
- No phone, email, hours, or website listed. Last post Dec 2024.

## Goals
- One page, mobile first, Lighthouse 95+.
- Primary action: **request a quote** (form). Secondary: call/text, Messenger.
- Local SEO: "custom barn doors Springdale / Northwest Arkansas".

## Non-goals
Shop/cart, blog, CMS, accounts, analytics. Add when Jeff asks.

## Anti-goals
A dead form, slow images, a theme or npm toolchain someone has to maintain.

## Approaches
1. **Hand-written Hugo layouts, no theme (picked).** Few files, nothing to update.
2. Hugo + third-party theme: faster start, but theme upkeep and bloat.
3. Plain HTML: no build, but loses Hugo image processing, sitemap, and config-driven content.

## Decided
- Sections: hero, what Jeff builds (4 cards), gallery, review, how it works, quote/contact.
- Quote form posts to a form service URL set in `hugo.toml` (`params.formAction`,
  e.g. Formspree). Until it's set, the build warns and the page shows call/Messenger instead.
- Images via Hugo Pipes: WebP, responsive `srcset`, lazy-loaded below the fold.
- LocalBusiness JSON-LD, Open Graph image, sitemap, robots.txt.
- System font stack (zero font downloads).

## Left to the builder
Exact copy, colors, card art, process wording. Phone/email go in `hugo.toml` when Jeff provides them.
