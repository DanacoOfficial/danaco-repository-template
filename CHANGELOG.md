<!-- Copyright (c) 2026 Danaco Official | Danaco Holding Group Sp. z o.o. All rights reserved. -->
<!-- Use is subject to license terms: see the LICENSE file or https://www.danaco-group.pl -->
<!-- https://github.com/DanacoOfficial | support@danaco-group.pl -->
<!-- -->
<!-- Module:           CHANGELOG.md -->
<!-- Responsibility:   Records notable changes of Danaco Repository Template. -->
<!-- Dependencies:     none -->
<!-- Author:           Danaco Official -->
<!-- Version:          0.1.0, 2026-12-05 -->
<!-- License:          see the LICENSE file or https://www.danaco-group.pl -->

# Historia zmian

Format według [Keep a Changelog 1.1.0](https://keepachangelog.com/en/1.1.0/), wersjonowanie według
[Semantic Versioning 2.0.0](https://semver.org/spec/v2.0.0.html). Wpisy w sekcjach `Added`, `Changed`,
`Deprecated`, `Removed`, `Fixed`, `Security`; wydanie otrzymuje sekcję `## [wersja] - RRRR-MM-DD`.

## [Unreleased]

### Added

- Szablon repozytorium Danaco (profil `wieloskladnikowy`): dokumenty społeczności, zasady pracy w `docs/conventions/`,
  pełna weryfikacja lokalna, haki git i test układu repozytorium.

### Changed

- Jedyną blokadą na GitHub jest zakaz usunięcia gałęzi `main`. Hak `pre-commit` wypisuje ustalenia bez zatrzymywania commita, a hak
  `pre-push` skanuje sekrety i przypomina o pull requeście przy push do `main`. Własne kontrole projektu leżą w `.githooks/project/`.
- Szablon ma przepis wydania `.github/release.json` i opisy wydań w `docs/releases/`.

<!-- Copyright (c) 2026 Danaco Official | Danaco Holding Group Sp. z o.o. All rights reserved. -->
<!-- Use is subject to license terms: see the LICENSE file or https://www.danaco-group.pl -->
<!-- Support: support@danaco-group.pl -->
