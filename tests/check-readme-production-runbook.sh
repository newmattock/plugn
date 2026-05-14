#!/usr/bin/env bash
set -euo pipefail

readme="README.md"

required_terms=(
  "MYSQL_HOST"
  "MYSQL_USER"
  "MYSQL_PASSWORD"
  "MYSQL_DATABASE"
  "BACKUP_S3_URI"
)

for term in "${required_terms[@]}"; do
  if ! grep -q "$term" "$readme"; then
    echo "README.md is missing production runbook placeholder: $term" >&2
    exit 1
  fi
done

forbidden_regexes=(
  "cluster-[[:alnum:]-]+\\.rds\\.amazonaws\\.com"
  "--password=[^[:space:]]+"
  "--user=[[:alnum:]_]+"
  "anyone-can-upload"
)

for regex in "${forbidden_regexes[@]}"; do
  if grep -Eq -- "$regex" "$readme"; then
    echo "README.md still contains production credential pattern: $regex" >&2
    exit 1
  fi
done

echo "README production runbook uses placeholder environment variables."
