#!/bin/bash
# Aktualizuje cask do najnowszego wydania z GitHuba: wersja + SHA-256 paczki .zip.
# Użycie: ./scripts/bump.sh Sift   (albo bez argumentu — wszystkie)
set -euo pipefail
cd "$(dirname "$0")/.."
if [[ $# -eq 0 ]]; then
  set -- Sift Lumen Period Flurry Orbit Ferry Tally
fi
for app in "$@"; do
  cask="Casks/$(echo "${app}" | tr '[:upper:]' '[:lower:]').rb"
  if [[ ! -f "${cask}" ]]; then
    echo "– ${app}: brak ${cask}, pomijam"
    continue
  fi
  tag=$(gh release view --repo "gaddlyfr/${app}" --json tagName --jq .tagName)
  version="${tag#v}"
  sha=$(gh release view --repo "gaddlyfr/${app}" --json assets \
    --jq ".assets[] | select(.name==\"${app}-${version}.zip\") | .digest" | sed 's/^sha256://')
  if [[ -z "${sha}" ]]; then
    echo "❌ ${app}: brak paczki ${app}-${version}.zip w wydaniu ${tag}"
    exit 1
  fi
  sed -i '' -e "s/^  version \".*\"/  version \"${version}\"/" -e "s/^  sha256 \".*\"/  sha256 \"${sha}\"/" "${cask}"
  echo "✓ ${app} ${version}"
done
