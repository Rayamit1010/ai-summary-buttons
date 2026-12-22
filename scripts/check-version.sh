#!/usr/bin/env bash
# Checks that the three version numbers agree and are not blank:
#   - "Version:" in the ai-summary-buttons.php plugin header
#   - define('AISB_VERSION', '...') in ai-summary-buttons.php
#   - "Stable tag:" in readme.txt
# With an argument (a tag such as v2.5.3), also checks the tag matches.
# Prints the version on success.
set -euo pipefail

# Header and Stable tag: trim only surrounding whitespace and CR line endings.
# AISB_VERSION: keep the quoted value exactly, so any whitespace in it fails.
trim() { sed -E 's/\r$//; s/^[[:space:]]+//; s/[[:space:]]+$//'; }
header=$(grep -m1 -E '^[[:space:]]*\*[[:space:]]*Version:' ai-summary-buttons.php | sed -E 's/.*Version://' | trim || true)
constant=$(grep -m1 -E "define\(['\"]AISB_VERSION['\"]" ai-summary-buttons.php | sed -E "s/.*AISB_VERSION['\"][[:space:]]*,[[:space:]]*['\"]([^'\"]*)['\"].*/\1/" || true)
stable=$(grep -m1 -E '^Stable tag:' readme.txt | sed -E 's/^Stable tag://' | trim || true)

echo "plugin header: '${header}'  AISB_VERSION: '${constant}'  readme Stable tag: '${stable}'" >&2

fail=0
for pair in "plugin header:${header}" "AISB_VERSION:${constant}" "readme Stable tag:${stable}"; do
  name=${pair%%:*}
  value=${pair#*:}
  if [[ ! "$value" =~ ^[0-9]+(\.[0-9]+)+$ ]]; then
    echo "::error::${name} version is missing or not a version number ('${value}')" >&2
    fail=1
  fi
done
[[ $fail -eq 0 ]] || exit 1

if [[ "$header" != "$constant" || "$header" != "$stable" ]]; then
  echo "::error::Version numbers differ: header ${header}, AISB_VERSION ${constant}, Stable tag ${stable}" >&2
  exit 1
fi

if [[ $# -ge 1 && "$1" != "v${header}" ]]; then
  echo "::error::Tag $1 does not match plugin version ${header} (expected v${header})" >&2
  exit 1
fi

echo "$header"
