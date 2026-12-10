# Diabest Landing Page Implementation Plan

> **For agentic workers:** REQUIRED SUB-SKILL: Use superpowers:subagent-driven-development (recommended) or superpowers:executing-plans to implement this plan task-by-task. Steps use checkbox (`- [ ]`) syntax for tracking.

**Goal:** Deliver a responsive, standalone Diabest landing page that GitHub Pages can serve from the repository root.

**Architecture:** Use one semantic HTML document with a separate stylesheet and a small vanilla JavaScript file. Build the product phone mockups in HTML/CSS so the site has no remote imagery, frameworks, build step, or runtime dependencies. Preserve the existing Symfony application under `public/`.

**Tech Stack:** HTML, CSS, vanilla JavaScript, GitHub Pages.

**Spec:** `docs/superpowers/specs/2026-12-10-diabest-landing-page-design.md`

## Global Constraints

- Deliver `index.html`, `styles.css`, and `script.js` at the repository root.
- GitHub Pages must serve the site without a build command or runtime dependency.
- Keep the existing Symfony backend and its `/public` document root unchanged.
- Use local HTML/CSS artwork; do not rely on remote stock imagery.
- Do not imply that the email form stores or submits an address without an integration.
- Preserve the French copy, accents, and reference section order.
- No automated tests are requested; do not add or run tests.

## Review Focus

- At narrow widths, navigation and cards must remain usable without horizontal overflow.
- The mobile menu must open, close, and expose its state to assistive technology.
- In-page links must target stable section IDs and account for the sticky header.
- Email validation must provide a visible response without claiming a real subscription.
- All page assets and links must work from a GitHub Pages project subpath.

---

### Task 1: Build the static Diabest landing page

**Files:**
- Create: `index.html`
- Create: `styles.css`
- Create: `script.js`
- Modify: `README.md`

**Interfaces:**
- `index.html` links `styles.css` and loads `script.js` with `defer`.
- Navigation links use section IDs: `accueil`, `chiffres-cles`, `comment-ca-marche`, `fonctionnalites`, `benefices`, `offres`, and `inscription`.
- `script.js` owns the mobile menu toggle and client-side form feedback. It does not send or persist email data.

- [ ] Create semantic French markup with the reference sections in order: hero, problem cards, key figures and sources, how it works, feature comparison, benefits, offers, sign-up form, and footer.
- [ ] Use the reference palette (`#170505`, `#DE724D`, `#FAF0E0`, `#C5D2E8`, and white) and responsive layouts in `styles.css`; build phone/product-screen mockups from local markup and CSS.
- [ ] Implement accessible mobile navigation, smooth in-page navigation, and email-format validation with a clear front-end-only status message in `script.js`.
- [ ] Add a concise README section explaining how to select the branch root as the GitHub Pages source and noting that the sign-up form needs a provider to collect emails.
- [ ] Review the final diff for copied French content, project-subpath-safe asset references, and unchanged Symfony files. Do not add or run automated tests.
