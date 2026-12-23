<!-- Copyright (c) 2026 Danaco Official | Danaco Holding Group Sp. z o.o. All rights reserved. -->
<!-- Use is subject to license terms: see the LICENSE file or https://www.danaco-group.pl -->
<!-- https://github.com/DanacoOfficial | support@danaco-group.pl -->
<!-- -->
<!-- Module:           README.md -->
<!-- Responsibility:   Documents Danaco Repository Template. -->
<!-- Dependencies:     none -->
<!-- Author:           Danaco Official -->
<!-- Version:          0.1.0, 2026-12-05 -->
<!-- License:          see the LICENSE file or https://www.danaco-group.pl -->

<p align="center">
<picture>
  <source media="(prefers-color-scheme: dark)" srcset=".github/assets/banner-dark.png">
  <img src=".github/assets/banner.png" alt="Danaco Repository Template" width="100%">
</picture>
</p>

> **O projekcie.** Wzorzec repozytorium Danaco: dokumenty, haki i zasady pracy; projekty zakłada narzędzie GitRepository. Część [Danaco Official](https://github.com/DanacoOfficial), własność Danaco Holding Group Sp. z o.o. Dokumentacja jest po polsku.

# Danaco Repository Template

> **Nowy projekt.** Projekt zakłada wyłącznie narzędzie `GitRepository`. Przycisk „Use this template” kopiuje same pliki: bez nazwy projektu,
> gałęzi wydania, zestawów reguł, etykiet, ustawień bezpieczeństwa i wpisu w katalogu projektów.

Wzorzec repozytorium Danaco: dokumenty, haki i zasady pracy; projekty zakłada narzędzie GitRepository.

## Status

Wersja `0.1.0`, przed pierwszym wydaniem. Profil projektu: `wieloskladnikowy`. Projekt jest prowadzony według
standardu projektów Danaco.

## Układ repozytorium

Katalogi wymagane przez profil `wieloskladnikowy`: `apps services packages contracts deploy docs tests`. Katalogi dodaje się, gdy projekt ich używa;
pustych katalogów się nie zakłada.

| Ścieżka | Przeznaczenie |
|---|---|
| `docs/` | dokumentacja; zasady pracy w `docs/conventions/` |
| `tests/` | testy przekrojowe; test układu repozytorium w `tests/repository/` |
| `tools/ci/` | skrypty kontroli używane przez haki git i pełną weryfikację |
| `tools/git-test/` | pełna weryfikacja lokalna: skrypt `git-test.py` z poziomami przekazuje wywołanie pakietowi `danaco_git_test` serwera MCP Danaco (`tools/git-test/README.md`) |
| `.github/` | szablony zgłoszeń i PR, plik CODEOWNERS (informacyjny), konfiguracja weryfikacji (`git-test.json`, `git-test-exceptions.tsv`) |
| `.githooks/` | haki `pre-commit`, `commit-msg` i `pre-push` |
| `.env.example` | wzór zmiennych środowiska bez wartości |

## Kontrole

- Hak `pre-commit`: nagłówki plików, `tools/git-test/git-test.py --level pre-commit` (analiza statyczna zmienionych plików, konfigurowalność, standard projektu, gitleaks na zmianach w indeksie).
- Hak `commit-msg`: format komunikatu commita i podpis DCO.
- Hak `pre-push`: gitleaks na wypychanym zakresie, raport obszaru `config` bez blokady i własne kontrole projektu z `.githooks/project/`; push na `main` dostaje przypomnienie o pull requeście.
- Przed scaleniem wydania do `main`: `tools/git-test/git-test.py --level full --post-status` na głowie `release-X.Y.Z`; wynik jest zgłaszany jako status `danaco/git-test`, a niezielony wynik jest ostrzeżeniem, o którym decyduje Danaco Official. Linux i Windows są budowane i testowane na maszynach serwera; GitHub Actions jest domyślnie wyłączone i tylko w projekcie, który tego potrzebuje, służy do macOS albo na czas zajętych maszyn.
- Haki włącza polecenie `git config core.hooksPath .githooks` (narzędzie `GitRepository` robi to w `repository/`).

## Praca na kodzie

Gałęzie, commity, wydania i nazewnictwo opisują dokumenty w `docs/conventions/`, a zasady wkładu `CONTRIBUTING.md`.
Zmiany trafiają przez pull request do gałęzi `release-X.Y.Z`, a do `main` wchodzi wyłącznie sprawdzone wydanie.

## Bezpieczeństwo

Podatności zgłasza się prywatnie według `SECURITY.md`; nie zakłada się w tym celu publicznego zgłoszenia.

## Licencja

Wszelkie prawa zastrzeżone, Danaco Holding Group Sp. z o.o. Warunki zawiera plik `LICENSE`.

<!-- Copyright (c) 2026 Danaco Official | Danaco Holding Group Sp. z o.o. All rights reserved. -->
<!-- Use is subject to license terms: see the LICENSE file or https://www.danaco-group.pl -->
<!-- Support: support@danaco-group.pl -->
