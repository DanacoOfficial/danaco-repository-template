#!/usr/bin/env bash
# Copyright (c) 2026 Danaco Official | Danaco Holding Group Sp. z o.o. All rights reserved.
# Use is subject to license terms: see the LICENSE file or https://www.danaco-group.pl
# https://github.com/DanacoOfficial | support@danaco-group.pl
#
# Module:           tools/ci/check-branches.sh
# Responsibility:   Checks the branches of the GitHub repository and the bases of its open pull requests against the branch rules.
# Dependencies:     gh
# Author:           Danaco Official
# Version:          0.1.0, 2026-12-22
# License:          see the LICENSE file or https://www.danaco-group.pl

# Kontrola zasad gałęzi z docs/conventions/branches-and-releases.md: jedna otwarta gałąź release-X.Y.Z, brak gałęzi release/<nazwa>,
# każda inna gałąź jest głową otwartego pull requestu do gałęzi wydania, a do main celuje wyłącznie gałąź wydania albo hotfix/<opis>.
# Użycie: check-branches.sh [ORGANIZACJA/NAZWA] (domyślnie repozytorium GitHub katalogu bieżącego). Kody wyjścia: 0 zgodne, 1 naruszenie.
set -euo pipefail

repository=${1:-$(gh repo view --json nameWithOwner --jq .nameWithOwner)}
release_pattern='^release-[0-9]+\.[0-9]+\.[0-9]+$'
failures=0

fail() {
  echo "check-branches: $1" >&2
  failures=$((failures + 1))
}

branches=$(gh api --paginate "repos/$repository/branches?per_page=100" --jq '.[].name')
pulls=$(gh api --paginate "repos/$repository/pulls?state=open&per_page=100" --jq '.[] | "\(.number) \(.head.ref) \(.base.ref)"')
releases=$(grep -E "$release_pattern" <<<"$branches" || true)
count=$(grep -c . <<<"$releases" || true)
[ "$count" -eq 1 ] || fail "wymagana jest jedna otwarta gałąź release-X.Y.Z, liczba znalezionych: $count"
release=$(head -n 1 <<<"$releases")

while IFS= read -r branch; do
  if [ "$branch" = main ] || grep -Eq "$release_pattern" <<<"$branch"; then
    continue
  fi
  target=$release
  [[ "$branch" != hotfix/* ]] || target=main
  if [[ "$branch" == release/* ]]; then
    fail "gałąź $branch ma postać release/<nazwa>; gałąź wydania to release-X.Y.Z"
  elif ! awk -v head="$branch" -v base="$target" '$2 == head && $3 == base { found = 1 } END { exit !found }' <<<"$pulls"; then
    fail "gałąź $branch nie jest głową otwartego pull requestu do $target"
  fi
done <<<"$branches"

while read -r number head base; do
  if [ "$base" = main ] && [ "$head" != "$release" ] && [[ "$head" != hotfix/* ]]; then
    fail "pull request #$number celuje do main; zmień bazę: gh pr edit $number --base $release"
  fi
done <<<"$pulls"

[ "$failures" -eq 0 ] || exit 1
echo "check-branches: gałęzie zgodne z zasadami"

# Copyright (c) 2026 Danaco Official | Danaco Holding Group Sp. z o.o. All rights reserved.
# Use is subject to license terms: see the LICENSE file or https://www.danaco-group.pl
# Support: support@danaco-group.pl
