# Homebrew tap — aplikacje Gaddly

Moje aplikacje na Maca do instalacji przez [Homebrew](https://brew.sh).

```bash
brew tap gaddlyfr/tap
brew trust gaddlyfr/tap        # nowy Homebrew wymaga zaufania do tapów spoza Homebrew
brew install --cask gaddlyfr/tap/sift
brew install --cask gaddlyfr/tap/lumen
brew install --cask gaddlyfr/tap/period
brew install --cask gaddlyfr/tap/flurry
brew install --cask gaddlyfr/tap/orbit
brew install --cask gaddlyfr/tap/tally
```

Aktualizacja: `brew upgrade --cask sift` (albo `brew upgrade` dla wszystkich).
Odinstalowanie razem z danymi: `brew uninstall --zap --cask sift`.

| Cask | Aplikacja |
|---|---|
| `sift` | [Sift](https://github.com/gaddlyfr/Sift) — optymalizator i sprzątanie Maca |
| `lumen` | [Lumen](https://github.com/gaddlyfr/Lumen) — żywa tapeta i wygaszacz |
| `period` | [Period](https://github.com/gaddlyfr/Period) — plan lekcji z Librusa |
| `flurry` | [Flurry](https://github.com/gaddlyfr/Flurry) — pogoda na ekranie |
| `orbit` | [Orbit](https://github.com/gaddlyfr/Orbit) — hub aplikacji w pasku menu |
| `ferry` | [Ferry](https://github.com/gaddlyfr/Ferry) — pliki i schowek między Makiem a Windowsem |
| `tally` | [Tally](https://github.com/gaddlyfr/Tally) — statystyki Twojego kodu |

Aplikacje są podpisane ad hoc (bez notaryzacji Apple), dlatego cask po instalacji zdejmuje atrybut kwarantanny.

## Nowe wydanie

```bash
./scripts/bump.sh          # wszystkie casky do najnowszych wydań
./scripts/bump.sh Sift     # tylko jeden
```

## Licencja

MIT — zobacz [LICENSE](LICENSE).
