# Lone Star Rustic Designs site

Multi-page Hugo site for Jeff's woodshop in Springdale, AR (facebook.com/LSRUSTICDESIGNS).
Goal: barn door quote requests. This project is a public marketing site, an exception to
the personal-tool default, but it still has no accounts, CMS, npm or client JS.

- Preview: `hugo server`, then open http://localhost:1313 (shows `{{< jeff >}}` placeholders)
- Check before handing off: `sh scripts/check.sh` (also runs `scripts/check-guide.sh`)
- Build: `hugo --minify` (output in `public/`)
- Copy, phone, email, form endpoint, service area, review, steps: `hugo.toml` `[params]`
- Pages: `content/` (`barn-doors`, `signs`, `pet-silhouettes`, `crosses`, `door-guide`,
  `measure`, `doorway-worksheet`, `about`, `quote`, `thanks`) and `content/work/<slug>/`
- Photos: `assets/img/hero.webp`, `assets/img/about.webp`,
  `assets/img/products/{doors,signs,pets,crosses}.webp`, and `content/work/<slug>/*.webp`.
  Project photo file names become captions and alt text: `dark-arched-double-barn-doors.webp`.
- Missing Jeff facts: `{{< jeff "what's missing" >}}` (visible in `hugo server`, hidden in
  production, counted as build warnings by `scripts/check.sh`).
- Before launch: set `baseURL`, `phone`, `formAction` (Formspree or similar) and resolve
  open Jeff placeholders.
- No deploy, commit or push unless Ryan names that action.
- Overview & status: `README.md`, `ROADMAP.md`. Design, plans, story workflow: `docs/`.
