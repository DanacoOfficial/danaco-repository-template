<!-- Copyright (c) 2026 Danaco Official | Danaco Holding Group Sp. z o.o. All rights reserved. -->
<!-- Use is subject to license terms: see the LICENSE file or https://www.danaco-group.pl -->
<!-- https://github.com/DanacoOfficial | support@danaco-group.pl -->
<!-- -->
<!-- Module:           docs/conventions/branches-and-releases.md -->
<!-- Responsibility:   Branch model, protection of main and releases. -->
<!-- Dependencies:     none -->
<!-- Author:           Danaco Official -->
<!-- Version:          0.1.0, 2026-12-22 -->
<!-- License:          see the LICENSE file or https://www.danaco-group.pl -->

# Gałęzie i wydania

## Stan main

`main` jest bieżącym wydaniem. Między wydaniami trafia do niej wyłącznie hotfix, który nie zmienia produktu: poprawka kodu, nowa możliwość
i aktualizacja zależności czekają w gałęzi wydania. Przed pierwszym wydaniem `main` zawiera tylko szablon projektu.

## Gałęzie

| Gałąź | Zawartość | Powstaje z | Scalana do |
|---|---|---|---|
| `main` | bieżące wydanie | — | — |
| `release-X.Y.Z` | następne wydanie; pierwsza to `release-0.1.0` | `main` | `main`, przy wydaniu |
| `<typ>/<opis>` | jedna zmiana, na przykład `fix/header-check` | `release-X.Y.Z` | `release-X.Y.Z` |
| `hotfix/<opis>` | jedna poprawka komentarzy, nagłówków albo prozy | `main` | `main`, potem `release-X.Y.Z` |

- Typ jest taki jak w commitach (`feat`, `fix`, `docs`, `refactor`, `test`, `build`, `ci`, `chore`), a opis ma małe litery i myślniki.
- W repozytorium jest dokładnie jedna otwarta gałąź `release-X.Y.Z`. Gałęzi `release/<nazwa>` się nie zakłada.
- Każda gałąź zmiany jest głową otwartego pull requestu do `release-X.Y.Z`. Po scaleniu GitHub usuwa ją sam, a po zamknięciu
  pull requestu usuwa ją autor.
- Pull request do `main` z innej gałęzi niż `release-X.Y.Z` i `hotfix/<opis>` (na przykład od Dependabota) dostaje nową bazę:
  `gh pr edit <numer> --base release-X.Y.Z`.
- Gałąź zmiany może mieć drzewo robocze w `repository/worktree/<typ>/<opis>` katalogu projektu; po scaleniu drzewo jest usuwane.
- Zasady sprawdza `tools/ci/check-branches.sh`.

## Ochrona gałęzi i tagów

- jedyna blokada na GitHub: gałęzi `main` nie można usunąć (reguła przedsiębiorstwa); obowiązuje w każdym repozytorium;
- nadpisanie historii, bezpośredni push, a także zmiana, usunięcie i ręczne odtworzenie tagu są technicznie dozwolone i służą naprawie
  repozytorium; zwykła zmiana idzie drogą z sekcji „Zmiana”;
- wydanie wchodzi do `main` po statusie `danaco/git-test` w stanie `success`; pilnuje tego polecenie `danaco-repository-release`;
- commity i tagi wydań są podpisane;
- scalanie wyłącznie przez merge commit, bez kolejki scalania;
- po stronie GitHub nie wykonuje się żaden test ani analiza kodu (brak workflow, GitHub Actions wyłączone). Status `danaco/git-test`
  zgłasza pełna weryfikacja uruchomiona na serwerze, a dla hotfixu kontrola treści zmiany.

## Zmiana

1. Gałąź `<typ>/<opis>` powstaje z `release-X.Y.Z`.
2. Haki `pre-commit`, `commit-msg` i `pre-push` przechodzą. Są takie same w każdym repozytorium; własne kontrole projektu leżą
   w `.githooks/project/pre-commit` i `.githooks/project/pre-push`.
3. Pull request do `release-X.Y.Z` jest scalany poleceniem `gh pr merge <numer> --merge`.

## Wydanie

1. Commit wydania wchodzi do `release-X.Y.Z` przez pull request: numer wersji i sekcja `## [X.Y.Z] - RRRR-MM-DD` w `CHANGELOG.md`
   utworzona z `[Unreleased]`. Projekt z repozytorium publicznym dostaje też opis publiczny `X.Y.Z.md` w katalogu `docs/releases/`, bez nazw
   i adresów wewnętrznych.
2. Na głowie `release-X.Y.Z` wypchniętej na GitHub działa jedno polecenie:

   ```sh
   danaco-repository-release check X.Y.Z     # gotowość; niczego nie zmienia
   danaco-repository-release prepare X.Y.Z   # pull request do main i pełna weryfikacja; niczego nie publikuje
   danaco-repository-release publish X.Y.Z   # całe wydanie
   ```

3. Błąd weryfikacji albo budowy poprawia się pull requestem do `release-X.Y.Z` i ponawia to samo polecenie.

`publish` wykonuje w kolejności: gotowość, pełna weryfikacja `danaco-git-test`, `build`, podpisany tag `vX.Y.Z`, `deploy`, scalenie do `main`,
GitHub Release z wynikami testów, `channels`, `website`, `search`, `group`, `install`, opis repozytorium, gałąź następnego wydania i kontrola
końcowa. Tag powstaje dopiero po udanej weryfikacji i budowie. Ukończone kroki nie są powtarzane przy ponownym uruchomieniu.

Etapy projektu opisuje przepis `.github/release.json`. Każdy etap jest obowiązkowy: zawiera listę kroków (`name`, `run`) albo
`{"not_applicable": "powód"}`, gdy projekt go nie ma. Pusty etap zatrzymuje wydanie.

| Etap | Zawartość |
|---|---|
| `build` | budowa i podpis plików wydania, podgląd na stagingu |
| `deploy` | promocja na produkcję z możliwością cofnięcia |
| `channels` | katalogi pakietów i sklepy, na przykład winget |
| `website` | strona produktu: wersja, kontrola treści, odnośników i SEO, wdrożenie |
| `search` | IndexNow, mapa strony i Google Search Console |
| `group` | wersja i data na stronie Danaco Group |
| `install` | instalacja nowej wersji na serwerach i komputerach Danaco Official |

Repozytorium publiczne z pola `public_repository` dostaje wydanie z opisem i skrótem wyników testów, bez kodu i treści ustaleń.
Poprzednie wydania zostają na GitHub, a na serwerze według retencji wydań projektu.

Błąd opublikowanego wydania poprawia się tą samą drogą w następnej gałęzi `release-X.Y.Z`; pilną poprawkę publikuje się wcześniejszym wydaniem.

## Hotfix

Hotfix poprawia w `main`, bez numeru, tagu i pełnej weryfikacji, tekst, który nie zmienia produktu: komentarz, nagłówek pliku albo prozę
pliku Markdown. Pull request z gałęzi `hotfix/<opis>` do `main` sprawdza i scala polecenie `danaco-repository-release hotfix <numer>`, a potem
przenosi go do gałęzi wydania. Kontrola odrzuca zmianę kodu, konfiguracji, nagłówków sekcji, odnośników i obrazów, dodanie i usunięcie pliku oraz
zmianę większą niż 50 plików albo 500 wierszy. Odrzucona zmiana trafia do `release-X.Y.Z`.

## Wersje

- Wersja ma postać `X.Y.Z`. W kolejnym wydaniu rośnie ostatnia liczba: 0.1.0, 0.1.1, 0.1.2; po 0.1.9 jest 0.1.10.
- Zmianę pierwszej albo środkowej liczby ustala Danaco Official (opcja `--version-decided`).
- Wersje wstępne mają postać `1.2.0-rc.1`; metadane budowy po plusie.
- Wydanie serwerowe powstaje z commita wypchniętego na GitHub według pliku `release.conf` w katalogu `deploy/`
  (gdy projekt ma wydania serwerowe); identyfikator wydania to `<RRRRMMDD-GGMMSS>-<commit>`.

<!-- Copyright (c) 2026 Danaco Official | Danaco Holding Group Sp. z o.o. All rights reserved. -->
<!-- Use is subject to license terms: see the LICENSE file or https://www.danaco-group.pl -->
<!-- Support: support@danaco-group.pl -->
