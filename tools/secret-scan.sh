#!/usr/bin/env bash
# Fail if site files hold secrets. usage: tools/secret-scan.sh [path...] (default: sites)
set -eu
R="$(cd "$(dirname "$0")/.." && pwd)"; cd "$R"
[ $# -gt 0 ] || set -- sites
# WP Application Password (6 groups of 4), private keys, key/token/password assignments, common token prefixes
if grep -rInE '([A-Za-z0-9]{4} ){5}[A-Za-z0-9]{4}\b|-----BEGIN [A-Z ]*PRIVATE KEY|(api[_-]?key|secret|token|password|passwd|license[_-]?key|authorization)["'"'"' ]*[:=]["'"'"' ]*[A-Za-z0-9+/_.-]{12,}|sk-[A-Za-z0-9]{16,}|ghp_[A-Za-z0-9]{20,}' "$@" | grep -v '"secret_name"'; then
  echo "SECRET-LIKE content found above. Remove it (secrets live only in the cloud environment)."; exit 1
fi
echo "secret scan clean"
