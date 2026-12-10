#!/bin/zsh
# Aktualizuje cask do najnowszego wydania z GitHuba: wersja + SHA-256 paczki .zip.
# Użycie: ./scripts/bump.sh Sift   (albo bez argumentu — wszystkie)
set -euo pipefail
cd "$(dirname "$0")/.."
apps=("$@")
[[ ${#apps} -eq 0 ]] && apps=(Sift Lumen Period Flurry Orbit)
for app in $apps; do
  cask="Casks/${app:l}.rb"
  [[ -f "$cask" ]] || { echo "– $app: brak $cask, pomijam"; continue; }
  tag=$(gh release view --repo "gaddlyfr/$app" --json tagName --jq .tagName)
  version=${tag#v}
  sha=$(gh release view --repo "gaddlyfr/$app" --json assets --jq ".assets[] | select(.name==\"$app-$version.zip\") | .digest" | sed 's/^sha256://')
  [[ -n "$sha" ]] || { echo "❌ $app: brak paczki $app-$version.zip w wydaniu $tag"; exit 1; }
  sed -i '' -e "s/^  version \".*\"/  version \"$version\"/" -e "s/^  sha256 \".*\"/  sha256 \"$sha\"/" "$cask"
  echo "✓ $app $version"
done
