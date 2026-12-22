<!-- Copyright (c) 2026 Danaco Official | Danaco Holding Group Sp. z o.o. All rights reserved. -->
<!-- Use is subject to license terms: see the LICENSE file or https://www.danaco-group.pl -->
<!-- https://github.com/DanacoOfficial | support@danaco-group.pl -->
<!-- -->
<!-- Module:           docs/conventions/branches-and-releases.md -->
<!-- Responsibility:   Branch model, protection of main and releases. -->
<!-- Dependencies:     none -->
<!-- Author:           Danaco Official -->
<!-- Version:          0.1.0, 2026-12-05 -->
<!-- License:          see the LICENSE file or https://www.danaco-group.pl -->

# Gałęzie i wydania

## Stan main

`main` jest bieżącym wydaniem. Między wydaniami nie trafia do niej żaden commit: poprawka, nowa możliwość, zmiana dokumentacji
i aktualizacja zależności czekają w gałęzi wydania. Przed pierwszym wydaniem `main` zawiera tylko szablon projektu.

## Gałęzie

| Gałąź | Zawartość | Powstaje z | Scalana do |
|---|---|---|---|
| `main` | bieżące wydanie | — | — |
| `release-X.Y.Z` | następne wydanie; pierwsza to `release-0.1.0` | `main` | `main`, przy wydaniu |
| `<typ>/<opis>` | jedna zmiana, na przykład `fix/header-check` | `release-X.Y.Z` | `release-X.Y.Z` |

- Typ jest taki jak w commitach (`feat`, `fix`, `docs`, `refactor`, `test`, `build`, `ci`, `chore`), a opis ma małe litery i myślniki.
- W repozytorium jest dokładnie jedna otwarta gałąź `release-X.Y.Z`. Gałęzi `release/<nazwa>` się nie zakłada.
- Każda gałąź zmiany jest głową otwartego pull requestu do `release-X.Y.Z`. Po scaleniu GitHub usuwa ją sam, a po zamknięciu
  pull requestu usuwa ją autor.
- Pull request do `main` z innej gałęzi niż `release-X.Y.Z` (na przykład od Dependabota) dostaje nową bazę:
  `gh pr edit <numer> --base release-X.Y.Z`.
- Gałąź zmiany może mieć drzewo robocze w `repository/worktree/<typ>/<opis>` katalogu projektu; po scaleniu drzewo jest usuwane.
- Zasady sprawdza `tools/ci/check-branches.sh`.

## Ochrona gałęzi i tagów

- zestaw reguł „Ochrona main”: zmiana wchodzi do `main` i `release-*` wyłącznie przez pull request; bezpośredni push jest odrzucany;
- zestaw reguł „Kontrola wydania”: scalenie do `main` wymaga statusu commita `danaco/git-test` w stanie `success`; nikt nie ma obejścia;
- zestaw reguł „Ochrona tagów wydań”: tagu `v*` nie można zmienić ani usunąć;
- zakaz force-push i usunięcia `main`; commity są podpisane;
- scalanie wyłącznie przez merge commit, bez kolejki scalania;
- po stronie GitHub nie wykonuje się żaden test ani analiza kodu (brak workflow, GitHub Actions wyłączone). Status `danaco/git-test`
  zgłasza pełna weryfikacja uruchomiona na serwerze.

## Zmiana

1. Gałąź `<typ>/<opis>` powstaje z `release-X.Y.Z`.
2. Haki `pre-commit`, `commit-msg` i `pre-push` przechodzą.
3. Pull request do `release-X.Y.Z` jest scalany poleceniem `gh pr merge <numer> --merge`.

## Wydanie

1. Commit wydania wchodzi do `release-X.Y.Z` przez pull request: numer wersji i sekcja `## [X.Y.Z] - RRRR-MM-DD` w `CHANGELOG.md`
   utworzona z `[Unreleased]`.
2. `tools/ci/check-branches.sh` kończy się kodem 0.
3. Na głowie `release-X.Y.Z` wypchniętej na GitHub działa pełna weryfikacja:
   `python3 -I tools/git-test/git-test.py --level full --post-status`. Błąd poprawia się pull requestem do `release-X.Y.Z`
   i powtarza ten krok.
4. Pull request `release-X.Y.Z` → `main` jest scalany po statusie `success`.
5. Podpisany tag `vX.Y.Z` powstaje na sprawdzonym commicie, czyli na głowie `release-X.Y.Z` z kroku 3.
6. Z `main` powstaje gałąź następnego wydania i jest wypychana na GitHub.

Błąd opublikowanego wydania poprawia się tą samą drogą w następnej gałęzi `release-X.Y.Z`; pilną poprawkę publikuje się wcześniejszym wydaniem.

## Wersje

- Wersja według Semantic Versioning 2.0.0: `MAJOR.MINOR.PATCH`; `MAJOR` przy zmianie niekompatybilnej, `MINOR` przy
  nowej możliwości zgodnej wstecz, `PATCH` przy poprawce.
- Wersje wstępne mają postać `1.2.0-rc.1`; metadane budowy po plusie.
- Wydanie serwerowe powstaje z commita wypchniętego na GitHub według pliku `release.conf` w katalogu `deploy/`
  (gdy projekt ma wydania serwerowe); identyfikator wydania to `<RRRRMMDD-GGMMSS>-<commit>`.

<!-- Copyright (c) 2026 Danaco Official | Danaco Holding Group Sp. z o.o. All rights reserved. -->
<!-- Use is subject to license terms: see the LICENSE file or https://www.danaco-group.pl -->
<!-- Support: support@danaco-group.pl -->
