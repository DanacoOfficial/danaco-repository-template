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

# Kontrola commitów zakresu: Conventional Commits 1.0.0 (typ, zakres, opis do 72 znaków) i podpis DCO.
# Użycie: check-commits.sh PODSTAWA GŁOWICA albo check-commits.sh --message PLIK (hak commit-msg).
set -euo pipefail

pattern='^(feat|fix|docs|style|refactor|perf|test|build|ci|chore|revert)(\([a-z0-9._-]+\))?!?: [^ ].*$'
failures=0

check_message() {
  local label=$1 message=$2 subject
  subject=$(head -n 1 <<<"$message")
  if ! grep -Eq "$pattern" <<<"$subject" || [ "${#subject}" -gt 72 ]; then
    echo "$label: temat niezgodny z Conventional Commits 1.0.0 (do 72 znaków): $subject" >&2
    failures=$((failures + 1))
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
