# Diabest landing page design

## Intent

Build the French Diabest landing page shown in the supplied reference so it can be published as a static site on GitHub Pages. The page explains the product, its benefits and plans, and presents a signup form demonstration. Registrations are not open, and the form does not send or store email addresses.

## Goals

- Deliver a standalone `index.html`, `styles.css`, and `script.js` with no build step or runtime dependency.
- Match the reference's warm cream, orange, white, and dark brown palette, section order, typography hierarchy, cards, pricing, and navigation.
- Make the long desktop design responsive and usable on mobile, with working in-page navigation and a mobile menu.
- Keep any new artwork and UI mockups local to the repository.

## Non-goals

- Change the Symfony backend or its `/public` document root.
- Add a real mailing-list integration, account flow, or product backend.
- Reproduce every Figma layer as a literal one-to-one export.

## Anti-goals

- Do not add a framework, build pipeline, or third-party runtime dependency.
- Do not make the registration form appear to store an email address when no service is connected.
- Do not depend on remote stock imagery or assets that may disappear.

## Constraints

- GitHub Pages must be able to serve the site as static files.
- The repository is a Symfony starter; the static page belongs at the repository root, while Symfony's existing `public/index.php` remains unchanged.
- The provided Figma URL is not readable by the connected Figma account. Use the user's screenshot and pasted Figma CSS/text as the source of truth unless access is shared later.
- The reference's hero and phone imagery are not present in the repository. Recreate product screens with HTML/CSS and create any needed local decorative artwork during implementation.

## Approaches

1. **Standalone static page at repository root (recommended).** GitHub Pages can publish it directly from the branch root; no action workflow or build command is needed. This is the user's requested HTML/CSS/JS approach.
2. **Static page under `docs/`.** Keeps the repository root cleaner, but requires selecting `/docs` in the GitHub Pages settings.
3. **Continue using the Symfony/Twig landing page.** Preserves the existing local Docker experience, but cannot itself be hosted by GitHub Pages because Pages does not run PHP.

The user explicitly requested a static HTML/CSS/JS page for GitHub Pages. This proposal selects approach 1 as the simplest publishing path.

## Proposed implementation

- Use semantic French HTML for the navigation, hero, problem cards, key figures, how-it-works section, feature comparison, benefits, offers, sign-up area, and footer.
- Recreate the reference's phone/product UI as responsive HTML/CSS mockups. Use local artwork only if needed for photographic accents.
- Implement mobile navigation, smooth in-page links, and client-side email validation with a clear message explaining that no subscription is submitted until a provider is connected.
- Add concise GitHub Pages publishing instructions to the README without changing the existing Symfony setup.

## Builder calls

- Use the exact copy and statistics visible in the supplied reference where legible; preserve the French wording and accents.
- Treat the mobile menu and form feedback as lightweight progressive enhancement in vanilla JavaScript.
- The exact illustration treatment may be adapted to the local assets available, while retaining the reference composition and colors.
