# Quiet Ledger

The design system born in **Health Database**: a calm, honest record. Everything it shows is recorded, says how certain it is, and invents nothing. The frame is discreet so that **the data is the loudest thing on screen**. It has two themes, each designed rather than inverted from the other: **Daylight** (indigo over lavender) and **Night** (violet, cyan and pink glow over black).

Its code is the package **`vault-kit`** (repo `nthchild2/vault-kit`). *Quiet Ledger* is the name of the design. The package keeps its name so bitacora and personal-database-viewer, which install it by tag, don't break.

The full rules are in [`code/vault-kit/DESIGN.md`](code/vault-kit/DESIGN.md). It's one page and it's law: "if a rule and a screen disagree, the screen is wrong".

## Rules in one breath

- **Plain words, no jargon.** Call each thing what the person looking at it would call it.
- **Say how certain a figure is:** measured, in a document, said by the person, or worked out from other facts.
- **Facts, not commentary.** A chart draws what was recorded. A line stops where data is missing and isn't smoothed.
- **Colors are roles** (`styles/tokens.css`). A screen never writes its own color value. There are eight series colors (`--s1`…`--s8`) that stay distinct with color blindness. Good, warning and bad are reserved and never used for a series.
- **Never color alone:** out of range means ▲/▼ plus a word.
- **Charts:** no dual axes (different units go on separate lanes), a color follows its measure, every chart has its table, and counts start at zero.
- **Type:** Outfit (display) and Plus Jakarta Sans (text).
- **Private by default:** only on this computer, read-only, and nothing leaves unless someone turns it on.

## What's here

| Folder | What | Comes from |
|---|---|---|
| `code/vault-kit/` | The whole kit: `styles/tokens.css` and `styles/ui.css`, the React components (`src/ui`: Shell, PageHead, StatTile, MiniChart, TraceChart, Lanes, PeriodBars, YearGrid, RankList, HeatMap, PathMap, DataBrowser…), the read-only server core (`src/server`), and `gallery/` (every component with made-up data) | `nthchild2/vault-kit` at tag v0.3.1 (`code/SOURCE`) |
| `examples/nthchild.one/` | How a public website applies it without the React components: copies the tokens and styles, loads the fonts with `next/font` and adds its own layer (`site.css`) | `nthchild2/nthchild.one` |

There's no claude.ai artifact for this system yet. One can be made from `tokens.css` and `DESIGN.md` so it can be used in prototypes and design work, the same way Brutal-Glass has one.

## Applying it to a project

- **React app (Vite):** install the kit by tag and import the styles and components:
  ```json
  "dependencies": { "vault-kit": "git+https://github.com/nthchild2/vault-kit.git#v0.3.1" }
  ```
  ```ts
  import 'vault-kit/tokens.css';
  import 'vault-kit/ui.css';
  import { Shell, StatTile, Lanes } from 'vault-kit/ui';
  ```
- **Website or a page without the components:** copy `styles/tokens.css` and `styles/ui.css` as `examples/nthchild.one` does, with a header comment saying which kit version they come from. Load Outfit and Plus Jakarta Sans. Add the site's own roles in a separate file and don't edit the copies.
- **Theme:** it follows the system's preference. `data-theme="light"` or `"dark"` on `<html>` forces one.

## Refreshing the copy

`scripts/sync.sh` from the repo root copies the kit at whatever its local checkout points to (`~/Claude/Projects/personal database/vault-kit`). To pin a release, check out its tag there first.
