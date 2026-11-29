---
name: boletify-design
description: Use this skill to generate well-branded interfaces and assets for Boletify (a Mexican, Spanish-first event-ticketing platform for independent live music), either for production or throwaway prototypes/mocks/etc. Contains essential design guidelines, colors, type, fonts, assets, and UI kit components for prototyping in the "Brutal-Glass · Ánima Nocturna" system.
user-invocable: true
---

Read the `readme.md` file within this skill, and explore the other available files.

If creating visual artifacts (slides, mocks, throwaway prototypes, etc), copy assets out and create static HTML files for the user to view. If working on production code, you can copy assets and read the rules here to become an expert in designing with this brand.

If the user invokes this skill without any other guidance, ask them what they want to build or design, ask some questions, and act as an expert designer who outputs HTML artifacts _or_ production code, depending on the need.

## Fast orientation

- **Brand:** Boletify — Spanish-first (Mexican) ticketing for independent live
  music. Voice is informal "tú", transparent, with attitude. Core promise:
  **radical fee transparency** (always show the all-in price).
- **System:** "Brutal-Glass" — brutalist chassis (hard black brick-shadows,
  load-bearing 1.5px ink borders, sharp radii) + liquid glass artifacts
  (translucent, blurred, soft radii). Two shadow families, never blended.
- **Two surfaces:** **dark** = buyer experience (`class="dark"`); **light** =
  organiser Panel (cream/slate). Semantic tokens flip between them.
- **Color:** signal-lime = act (one CTA/screen) · rosa = feel · oxblood = stop.
- **Type:** Bricolage Grotesque (display 40px+), Inter (body), JetBrains Mono
  (all numbers, tabular). Overline = 11px +16% UPPERCASE with `·` separators.

## Files

- `styles.css` — link this; `@import`s all tokens (`tokens/`).
- `components/` — React primitives via `window.BoletifyDesignSystem_c6a0b5`
  (Button, Badge, Input, Card, GlassCard, EventCard, TicketArtifact, HeroKicker,
  Marquee, StatStrip). Each has a `.prompt.md` with usage.
- `ui_kits/buyer-web/` & `ui_kits/organiser-web/` — full clickable recreations
  to copy patterns from.
- `guidelines/` — foundation specimen cards.

When in doubt, the in-repo `docs/06-design-principles-2026.md` (referenced in
`readme.md`) is law.
