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

> **O projekcie.** Wzorzec repozytorium Danaco: dokumenty, workflow, haki i zasady pracy; projekty zakłada narzędzie GitRepositoryCreate. Część [Danaco Official](https://github.com/DanacoOfficial), własność Danaco Holding Group Sp. z o.o. Dokumentacja jest po polsku.

# Danaco Repository Template

Wzorzec repozytorium Danaco: dokumenty, workflow, haki i zasady pracy; projekty zakłada narzędzie GitRepositoryCreate.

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
| `tools/verify/` | pełna weryfikacja lokalna: jedno polecenie z poziomami (`tools/verify/README.md`) |
| `.github/` | szablony zgłoszeń i PR, plik CODEOWNERS, konfiguracja weryfikacji (`verify.json`, `verify-exceptions.tsv`) |
| `.githooks/` | haki `pre-commit` i `pre-push` |
| `.env.example` | wzór zmiennych środowiska bez wartości |

## Kontrole

- Hak `pre-commit`: nagłówki plików, `tools/verify/verify.py --level pre-commit` (analiza statyczna zmienionych plików, konfigurowalność, standard projektu, gitleaks na zmianach w indeksie).
- Hak `pre-push`: gitleaks na wypychanym zakresie, `tools/verify/verify.py --level pre-push` (testy dotknięte zmianą) i `tests/run-all.sh`.
- Przed scaleniem: `tools/verify/verify.py --level full --post-status` zgłasza status commita `danaco/verification`; reguły gałęzi wymagają tego statusu. GitHub Actions nie uruchamia kontroli.
- Haki włącza polecenie `git config core.hooksPath .githooks` (narzędzie `GitRepositoryCreate` robi to w `repository/`).

## Praca na kodzie

Gałęzie, commity, wydania i nazewnictwo opisują dokumenty w `docs/conventions/`, a zasady wkładu `CONTRIBUTING.md`.
Zmiany trafiają do `main` wyłącznie przez pull request i kolejkę scalania.

## Bezpieczeństwo

Podatności zgłasza się prywatnie według `SECURITY.md`; nie zakłada się w tym celu publicznego zgłoszenia.

## Licencja

Wszelkie prawa zastrzeżone, Danaco Holding Group Sp. z o.o. Warunki zawiera plik `LICENSE`.

<!-- Copyright (c) 2026 Danaco Official | Danaco Holding Group Sp. z o.o. All rights reserved. -->
<!-- Use is subject to license terms: see the LICENSE file or https://www.danaco-group.pl -->
<!-- Support: support@danaco-group.pl -->
