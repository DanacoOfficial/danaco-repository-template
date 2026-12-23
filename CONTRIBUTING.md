<!-- Copyright (c) 2026 Danaco Official | Danaco Holding Group Sp. z o.o. All rights reserved. -->
<!-- Use is subject to license terms: see the LICENSE file or https://www.danaco-group.pl -->
<!-- https://github.com/DanacoOfficial | support@danaco-group.pl -->
<!-- -->
<!-- Module:           CONTRIBUTING.md -->
<!-- Responsibility:   States the rules of contributing to Danaco Repository Template. -->
<!-- Dependencies:     none -->
<!-- Author:           Danaco Official -->
<!-- Version:          0.1.0, 2026-12-23 -->
<!-- License:          see the LICENSE file or https://www.danaco-group.pl -->

# Zasady wkładu

Dokument obowiązuje każdego, kto zmienia repozytorium `danaco-repository-template`. Szczegóły są w `docs/conventions/`.

## Przepływ zmiany

1. Gałąź krótkotrwała z otwartej gałęzi wydania `release-X.Y.Z`, nazwa `<typ>/<opis>` (typ jak w commitach), na przykład `fix/header-check`.
2. Commity według Conventional Commits 1.0.0 z podpisem DCO (`git commit -s`); zasady w `docs/conventions/commits.md`.
3. Haki `pre-commit`, `commit-msg` i `pre-push` (włączone przez `git config core.hooksPath .githooks`) muszą przechodzić; nie omija się ich
   opcją `--no-verify`.
4. Pull request do `release-X.Y.Z` z wypełnionym szablonem, scalany jako jedna rewizja (`gh pr merge <numer> --squash`), bez przeglądu i
   zatwierdzeń opiekuna. Do `main` wchodzi wyłącznie wydanie albo hotfix, też przez pull request (`docs/conventions/branches-and-releases.md`).
5. Testy i kontrole działają na serwerze Danaco. Wynik pełnej weryfikacji `tools/git-test/git-test.py --level full --post-status` (opis poziomów
   w `tools/git-test/README.md`) jest raportem: niezielona kontrola przed wydaniem jest ostrzeżeniem, a o publikacji decyduje Danaco Official.
   Linux i Windows są budowane i testowane na maszynach serwera; GitHub Actions jest domyślnie wyłączone i tylko w projekcie, który tego potrzebuje, służy do macOS albo na czas zajętych maszyn.
6. Kontrola standardu projektu (`tools/standard/check-project-standard.py`) działa w hakach i w pełnej weryfikacji; jej reguły i konfigurację
   opisuje `tools/standard/README.md`. Plików kontroli nie zmienia się lokalnie.

## Podpis DCO

Każdy commit ma wiersz `Signed-off-by: Imię Nazwisko <adres e-mail>` (Developer Certificate of Origin 1.1,
https://developercertificate.org/). Dodaje go opcja `-s` polecenia `git commit`. Podpis oznacza, że wkład może być
przekazany Danaco Holding Group Sp. z o.o. na warunkach pliku `LICENSE`.

## Dokumentacja i język

- komentarze, dokumentacja i teksty interfejsu po polsku;
- nazwy plików, katalogów, identyfikatory, klucze konfiguracji, zmienne środowiska, flagi i trasy po angielsku;
- zasady nazewnictwa: `docs/conventions/naming.md`.

## Historia zmian

Zmiana widoczna dla użytkownika dostaje wpis w sekcji `[Unreleased]` pliku `CHANGELOG.md` (Keep a Changelog 1.1.0).

## Zachowanie

Obowiązuje `CODE_OF_CONDUCT.md`. Podatności zgłasza się według `SECURITY.md`.

<!-- Copyright (c) 2026 Danaco Official | Danaco Holding Group Sp. z o.o. All rights reserved. -->
<!-- Use is subject to license terms: see the LICENSE file or https://www.danaco-group.pl -->
<!-- Support: support@danaco-group.pl -->
