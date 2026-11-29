# Design systems

This repo holds the two design systems we reuse across projects, with their design, their code, and what's needed to apply them to a new project.

| System | Born in | Look | Used by |
|---|---|---|---|
| [**Brutal-Glass**](brutal-glass/) | Boletify | Brutalist chassis with glass objects. Ink and bone, electric lime for acting, rosa mexicano for feeling. Dark for buyers, light for organizers. | Boletify (web and app) |
| [**Quiet Ledger**](quiet-ledger/) | Health Database | A calm, honest record where the data is the loudest thing. Indigo over lavender (Daylight) and violet glow over black (Night). | bitacora, personal-database-viewer, nthchild.one |

## What each folder has

```
<system>/
  README.md    the system in one page: what it is, its rules, how to apply it
  system/      the documented design: tokens, brand guide, components ready for HTML, UI kits
  code/        the system's code as it lives in its home repo (copied; SOURCE says from which commit)
  docs/        the originals that define it (principles, product, UX)
  examples/    how an existing project applies it
scripts/sync.sh   copies code/, docs/ and examples/ again from their repos
```

## Where the truth lives

These folders are **copies**. Each system's source of truth is still its repo:

- Brutal-Glass: `nthchild2/boletify` (`packages/ui`, `tailwind.config.js`, `apps/*/styles`) and the claude.ai artifact *Boletify Design System* (`system/`).
- Quiet Ledger: `nthchild2/vault-kit`, which is installed by git tag.

When a source changes, run `scripts/sync.sh`, review the diff and commit. Don't edit `code/` here: change the source and sync again.
