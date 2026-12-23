#!/usr/bin/env bash
# Copyright (c) 2026 Danaco Official | Danaco Holding Group Sp. z o.o. All rights reserved.
# Use is subject to license terms: see the LICENSE file or https://www.danaco-group.pl
# https://github.com/DanacoOfficial | support@danaco-group.pl
#
# Module:           tools/ci/check-commits.sh
# Responsibility:   Checks Conventional Commits and DCO sign-off of a range of commits.
# Dependencies:     git
# Author:           Danaco Official
# Version:          0.1.0, 2026-12-05
# License:          see the LICENSE file or https://www.danaco-group.pl

# Kontrola commitów zakresu: Conventional Commits 1.0.0 (typ, obszar z listy, opis bez limitu długości) i podpis DCO.
# Obszar jest opcjonalny; gdy jest podany, to jeden ze stałych obszarów (AREAS) albo nazwa katalogu w apps/, services/ lub packages/.
# Podpis DCO (Signed-off-by) nie musi zgadzać się z autorem commita, bo scalenie squash na GitHub może ustawić autora na adres konta.
# Użycie: check-commits.sh PODSTAWA GŁOWICA albo check-commits.sh --message PLIK (hak commit-msg).
set -euo pipefail

readonly AREAS="deps ci docs tools repository release"
pattern='^(feat|fix|docs|style|refactor|perf|test|build|ci|chore|revert)(\(([a-z0-9._-]+)\))?!?: [^ ].*$'
failures=0

root=$(git rev-parse --show-toplevel)
areas=" $AREAS "
for directory in "$root"/apps/*/ "$root"/services/*/ "$root"/packages/*/; do
  [ -d "$directory" ] || continue
  areas="$areas$(basename "$directory") "
done

check_message() {
  local label=$1 message=$2 subject area
  subject=$(head -n 1 <<<"$message")
  if ! grep -Eq "$pattern" <<<"$subject"; then
    echo "$label: temat niezgodny z Conventional Commits 1.0.0: $subject" >&2
    failures=$((failures + 1))
  else
    area=$(sed -nE 's/^[a-z]+\(([a-z0-9._-]+)\).*/\1/p' <<<"$subject")
    if [ -n "$area" ] && [[ "$areas" != *" $area "* ]]; then
      echo "$label: obszar '$area' spoza listy ($(xargs <<<"$areas")): $subject" >&2
      failures=$((failures + 1))
    fi
  fi
  if ! grep -Eq '^Signed-off-by: .+ <.+>$' <<<"$message"; then
    echo "$label: brak podpisu DCO (Signed-off-by); użyj git commit -s" >&2
    failures=$((failures + 1))
  fi
}

if [ "${1:-}" = --message ]; then
  message=$(git stripspace --strip-comments <"${2:?plik komunikatu}")
  if ! grep -Eq '^(Merge|Revert) ' <<<"$message"; then
    check_message commit-msg "$message"
  fi
else
  base=${1:?podstawa zakresu}
  head=${2:?głowica zakresu}
  for commit in $(git rev-list --no-merges "$base..$head"); do
    check_message "commit $commit" "$(git log -1 --format=%B "$commit")"
  done
fi

if [ "$failures" -ne 0 ]; then
  exit 1
fi
echo "check-commits: commity poprawne"

# Copyright (c) 2026 Danaco Official | Danaco Holding Group Sp. z o.o. All rights reserved.
# Use is subject to license terms: see the LICENSE file or https://www.danaco-group.pl
# Support: support@danaco-group.pl
