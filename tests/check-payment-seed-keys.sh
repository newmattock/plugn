#!/usr/bin/env bash
set -euo pipefail

seed_files=(
  "docker-entrypoint-initdb.d/plugn.sql"
  "common/fixtures/data/restaurant.php"
)

for file in "${seed_files[@]}"; do
  if grep -Eq "s[kp]_(test|live)_[A-Za-z0-9]+" "$file"; then
    echo "$file still contains live-shaped payment provider keys." >&2
    exit 1
  fi
done

echo "Payment provider keys in seed fixtures are sanitized."
