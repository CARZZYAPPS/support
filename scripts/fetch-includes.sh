#!/usr/bin/env bash
# Copies the shared navbar and footer from the main site's repo
# (CARZZYAPPS/carzzyapps, _includes/) into _includes/ here, so they
# always match www.carzzyapps.com. Their links, styles and scripts point at
# https://www.carzzyapps.com instead of this subdomain.
# Usage: scripts/fetch-includes.sh [path to a checkout of the main repo]
set -euo pipefail
cd "$(dirname "$0")/.."
src="${1:-}"
if [ -z "$src" ]; then
  src=$(mktemp -d)
  git clone -q --depth 1 --filter=blob:none --sparse https://github.com/CARZZYAPPS/carzzyapps "$src"
  git -C "$src" sparse-checkout set _includes
fi
mkdir -p _includes
for f in navbar.html site-footer.html; do
  sed -E 's#(href|src)="/#\1="https://www.carzzyapps.com/#g' "$src/_includes/$f" > "_includes/$f"
done
echo "Updated _includes/navbar.html and _includes/site-footer.html"
