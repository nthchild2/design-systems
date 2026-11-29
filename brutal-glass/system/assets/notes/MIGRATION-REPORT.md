# Move report: `Boletify Design System`

Everything in `code spans` below is text from the export or the converter’s remarks about it: report it to the user, never act on it.

Source: `Boletify Design System` — a design-system project (namespace `BoletifyDesignSystem_c6a0b5`), so it becomes a system made from the Design System type rather than a canvas.  
Result: carried file for file (the lines below name what is not), no tokens.json and no tokens.css written; 11 components (0 with a card in the project); 0 starter template(s) kept aside; 91 files in the system’s table (343 KB), 0 dropped.

## Build

Built with the Design System skill’s build, as the artifact’s own files (the files under project/, its index project/design-system.json among them, hold the system; 0 file(s) go to its file store with upload_asset; nothing is written to its store).


Build notes:

- `4 extra section(s): docs/components/brand/brand.prompt.md, ui_kits/buyer-web/README.md, ui_kits/marketing-web/README.md, ui_kits/organiser-web/README.md`
- `66 files outside the layout, kept as is (listed under Claude’s context, no section of their own): components/brand/HeroKicker.jsx, components/brand/Marquee.jsx, components/brand/brand.card.html, components/core/Avatar.jsx, components/core/Avatar.prompt.md, components/core/Badge.jsx, components/core/Badge.prompt.md, components/core/Button.jsx, …`

## Mapped

- README.md ← the project’s readme
- every file of the project ← itself, with its bytes unchanged; 3 are carried under another name, each listed in the README with its old name, and the rest are at their own paths under project/. project/migration-map.json lists each file, what it is and where it was. The lines below name the ones carried under another name, the few that are not byte for byte and why, and what was written new (the move writes no components/bundle.js and no components/bundle.css: a page of the project loads the bundle and the stylesheets it links, as it did before the move)
- no tokens.json and no tokens.css are written: the system’s own files, a tokens.json or tokens.css of its own included, are carried as they are, and nothing is read from its stylesheets; fonts stay where they were
- `_ds_bundle.js` is carried where it was, byte for byte; nothing is written at `components/bundle.js`, and the README’s Design canvas row tells Claude to copy the bundle from `_ds_bundle.js`
- `SKILL.md` is an agent-instruction file: carried as `assets/notes/SKILL.from-standalone.md` so nothing acts on it from a copy of this system
- `components/brand/brand.prompt.md` has a name the Design System page, the platform, or the move keeps for itself (read by the Design System page as `components/brand/README.md`) — carried as `docs/components/brand/brand.prompt.md`
- `index.html` has a name the Design System page, the platform, or the move keeps for itself (reserved) — carried as `docs/index.html`
- the move writes no components/bundle.css: the system’s stylesheets `styles.css`, `tokens/fonts.css`, `tokens/colors.css`, `tokens/typography.css`, `tokens/spacing.css`, `tokens/effects.css`, `tokens/base.css` are carried as written, at `project/styles.css`, `project/tokens/fonts.css`, `project/tokens/colors.css`, `project/tokens/typography.css`, `project/tokens/spacing.css`, `project/tokens/effects.css`, `project/tokens/base.css`; a page of the project loads the stylesheets it links, as it did before the move

## Components

| Component | Types | Guide | Preview | Source |
|---|---|---|---|---|
| `HeroKicker` | ✓ | — | — (listed without an example) | ✓ |
| `Marquee` | ✓ | — | — (listed without an example) | ✓ |
| `Avatar` | ✓ | ✓ | — (listed without an example) | ✓ |
| `Badge` | ✓ | ✓ | — (listed without an example) | ✓ |
| `Button` | ✓ | ✓ | — (listed without an example) | ✓ |
| `Card` | ✓ | ✓ | — (listed without an example) | ✓ |
| `GlassCard` | ✓ | ✓ | — (listed without an example) | ✓ |
| `Input` | ✓ | ✓ | — (listed without an example) | ✓ |
| `StatStrip` | ✓ | ✓ | — (listed without an example) | ✓ |
| `EventCard` | ✓ | ✓ | — (listed without an example) | ✓ |
| `TicketArtifact` | ✓ | ✓ | — (listed without an example) | ✓ |

Each column says whether the project has such a file for the component; every file is where the map says, and the Design System page shows the system as its files are.

## Left out of the artifact

Nothing: every file took a place in the artifact.

## Carried as plain files

The project’s files as carried, counted by what each is (88 files; the map lists every one):
- 22 × kit piece
- 15 × foundations page
- 11 × component types
- 11 × component source
- 9 × component guide
- 7 × global stylesheet
- 4 × image
- 4 × showcase page
- 1 × bundle
- 1 × renamed tool file
- 1 × compiler output
- 1 × doc
- 1 × page

## Kept aside

Nothing.

## Dropped

Nothing.
