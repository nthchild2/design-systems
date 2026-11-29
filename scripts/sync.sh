#!/usr/bin/env bash
# Copies each design system's code and docs from the repos where they live into this folder.
# Run it again whenever a source changes; then review the diff and commit.
#
#   scripts/sync.sh            # copy from the default local checkouts
#   BOLETIFY=~/x VAULT_KIT=~/y scripts/sync.sh
#
# The Brutal-Glass "system/" folder comes from the Claude artifact, not from a repo; it is refreshed by hand
# (see brutal-glass/README.md, "Where each part comes from").
set -euo pipefail

ROOT="$(cd "$(dirname "$0")/.." && pwd)"
PROJECTS="${PROJECTS:-$HOME/Claude/Projects}"
BOLETIFY="${BOLETIFY:-$PROJECTS/Boletify}"
VAULT_KIT="${VAULT_KIT:-$PROJECTS/personal database/vault-kit}"
NTHCHILD="${NTHCHILD:-$PROJECTS/Obelisk Software/nthchild.one}"

copy() { # copy <src> <dest>: one file, creating the folder
  mkdir -p "$(dirname "$2")"
  cp "$1" "$2"
}

stamp() { # stamp <repo>: "<repo url> @ <short sha> (<date>)"
  local url sha date
  url="$(git -C "$1" remote get-url origin | sed 's/\.git$//')"
  sha="$(git -C "$1" rev-parse --short HEAD)"
  date="$(git -C "$1" log -1 --format=%cs)"
  echo "$url @ $sha ($date)"
}

# ---------- Brutal-Glass (Boletify) ----------
BG="$ROOT/brutal-glass"
rm -rf "$BG/code" "$BG/docs"

# The shared component library: React Native components with web variants, theme and shadows.
mkdir -p "$BG/code/packages-ui"
rsync -a --exclude node_modules --exclude dist "$BOLETIFY/packages/ui/" "$BG/code/packages-ui/"

# The token wiring: Tailwind config, CSS variables, theme providers and the brand components of each app.
copy "$BOLETIFY/tailwind.config.js"                       "$BG/code/tailwind.config.js"
copy "$BOLETIFY/apps/web/styles/global.css"               "$BG/code/web/styles/global.css"
copy "$BOLETIFY/apps/web/components/brutal-glass.tsx"     "$BG/code/web/components/brutal-glass.tsx"
copy "$BOLETIFY/apps/web/components/theme-toggle.tsx"     "$BG/code/web/components/theme-toggle.tsx"
copy "$BOLETIFY/apps/web/lib/theme.tsx"                   "$BG/code/web/lib/theme.tsx"
copy "$BOLETIFY/apps/native/tailwind.config.js"           "$BG/code/native/tailwind.config.js"
copy "$BOLETIFY/apps/native/tailwind.css"                 "$BG/code/native/tailwind.css"
copy "$BOLETIFY/apps/native/components/brutal-mobile.tsx" "$BG/code/native/components/brutal-mobile.tsx"
copy "$BOLETIFY/apps/native/components/theme-toggle.tsx"  "$BG/code/native/components/theme-toggle.tsx"
copy "$BOLETIFY/apps/native/lib/theme.tsx"                "$BG/code/native/lib/theme.tsx"

# The design canon.
for f in 02-product-design.md 03-ux-design.md 06-design-principles-2026.md design-preview.html; do
  copy "$BOLETIFY/docs/$f" "$BG/docs/$f"
done
copy "$BOLETIFY/docs/roadmap/tickets/INFRA-004-design-tokens-ui.md" "$BG/docs/tickets/INFRA-004-design-tokens-ui.md"
copy "$BOLETIFY/docs/roadmap/tickets/INFRA-005-ui-components.md"    "$BG/docs/tickets/INFRA-005-ui-components.md"

echo "$(stamp "$BOLETIFY")" > "$BG/code/SOURCE"

# ---------- Quiet Ledger (vault-kit) ----------
QL="$ROOT/quiet-ledger"
rm -rf "$QL/code" "$QL/examples"

# The whole kit as committed (no node_modules, no build output), at whatever the checkout points to.
mkdir -p "$QL/code/vault-kit"
git -C "$VAULT_KIT" archive HEAD | tar -x -C "$QL/code/vault-kit"
echo "$(stamp "$VAULT_KIT") $(git -C "$VAULT_KIT" describe --tags --always)" > "$QL/code/SOURCE"

# How a public website applies it: nthchild.one copies the tokens and styles and adds its own layer.
copy "$NTHCHILD/src/styles/vault-kit/tokens.css" "$QL/examples/nthchild.one/styles/vault-kit/tokens.css"
copy "$NTHCHILD/src/styles/vault-kit/ui.css"     "$QL/examples/nthchild.one/styles/vault-kit/ui.css"
copy "$NTHCHILD/src/app/site.css"                "$QL/examples/nthchild.one/app/site.css"
copy "$NTHCHILD/src/app/globals.css"             "$QL/examples/nthchild.one/app/globals.css"
copy "$NTHCHILD/src/app/layout.tsx"              "$QL/examples/nthchild.one/app/layout.tsx"
echo "$(stamp "$NTHCHILD")" > "$QL/examples/nthchild.one/SOURCE"

echo "Synced. Review with: git -C \"$ROOT\" status"
