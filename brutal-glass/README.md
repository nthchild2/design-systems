# Brutal-Glass

**Boletify's** design system, also called *Ánima Nocturna* in its palette. The thesis is one tension: **structural honesty meets material wonder**. The chassis is brutalist: load-bearing borders, hard black shadows, no blur. The objects people value (tickets, panels, sheets) are glass: translucent, glowing, tactile.

The full brand guide (voice, color, type, motion, iconography) is in [`system/README.md`](system/README.md). The manifesto it implements is [`docs/06-design-principles-2026.md`](docs/06-design-principles-2026.md).

## Rules in one breath

- **Color is structure.** Ink is the page, bone is the light. **Signal** (`#C6FF2E`, lime) is where you *act*: one per screen, the primary CTA only. **Rosa mexicano** (`#FF2E88`) is where you *feel*: price, save, urgency. **Oxblood** (`#7A1020`) is where you're *stopped*.
- **Three families:** Bricolage Grotesque (display, 40px+), Inter (body), JetBrains Mono (every price, date and ID, always tabular).
- **Radii by register:** sharp 0/2/4 brutal · 8/14 utility · 22/28/40 glass. Never mix registers in one element.
- **Two shadows that never blend:** *brick* (hard, black, absorbed on press) and *glass* (blur and catch-light).
- **Motion is instant or expressive:** 80ms linear for state, 420ms with overshoot for objects. Never 200ms ease-in-out.
- **Dark** = buyer experience. **Light** = organizer panel.

## What's here

| Folder | What | Comes from |
|---|---|---|
| `system/` | `tokens.json` (the source of every value), `tokens.css` (generated), `styles.css` (the single entry point), 11 components as an HTML bundle (`components/bundle.js` + `bundle.css`, with `.d.ts`, README and preview for each), three UI kits (buyer, organizer, marketing), social icons, and `archived/` (the earlier version of the tokens split by family) | claude.ai artifact [Boletify Design System](https://claude.ai/artifact/5RBwZhgFatNHpXvqyFk7La), version of 2026-11-05 |
| `code/packages-ui/` | `@repo/ui`: the real library. React Native components with a `.web.tsx` variant each (Avatar, Badge, Button, Card, GlassCard, Input, Text), `theme.ts` (palette) and `shadows.ts` | `boletify/packages/ui` |
| `code/web/`, `code/native/` | How each app wires the tokens: CSS variables per theme (`global.css`, `tailwind.css`), theme provider and toggle, and the brand components (`brutal-glass.tsx`, `brutal-mobile.tsx`) | `boletify/apps/web`, `boletify/apps/native` |
| `code/tailwind.config.js` | The semantic tokens (`bg`, `fg`, `primary`, `accent`…) as Tailwind classes over CSS variables | `boletify/` |
| `docs/` | Principles, product design, UX, the visual preview, and the two tokens and components tickets | `boletify/docs` |

`code/SOURCE` records the commit it was copied from.

## Artifact and code: what differs

The artifact was built from the repo on 2026-11-05. Since then the code changed:

- **Tokens:** no change, so `tokens.json` still matches `global.css` and `theme.ts`.
- **Input:** the web version now takes React Native's `TextInput` API (2026-11-15). The artifact's `Input` still has the earlier props.
- Duplicate old files at the root of `packages/ui/src` were deleted (2026-11-20). The artifact wasn't affected.

The artifact also has things the code doesn't: EventCard, TicketArtifact, HeroKicker, Marquee and StatStrip as separate components (in the app they're inside `brutal-glass.tsx`), the UI kits and the brand guide.

## Applying it to a project

- **Static HTML or any web page:** copy `system/styles.css`, `system/tokens.css` and `system/components/bundle.css`, then link `styles.css`. Load the three Google Fonts. Put `data-theme="dark"` and `class="dark"` on `<html>` for the dark theme. Use semantic variables (`var(--color-bg)`, `var(--color-primary)`) so the theme changes itself.
- **Prototype with components:** load React 18 and then `system/components/bundle.js`, and use `window.BoletifyDesignSystem_c6a0b5.{Button, EventCard, …}`.
- **Next.js / Expo with Tailwind:** copy `code/tailwind.config.js` (the `colors` section) and the variables in `code/web/styles/global.css`. For components, start from `code/packages-ui`.

## Refreshing the copy

- `code/` and `docs/`: `scripts/sync.sh` from the repo root.
- `system/`: download the artifact's `project/` files again (Claude can do it with the Artifact tool's `read` action) and replace the folder.
