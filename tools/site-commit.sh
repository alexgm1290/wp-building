#!/usr/bin/env bash
# Guard + commit one site's folder. usage: tools/site-commit.sh <slug> "<message>"   (does NOT push; open a PR from the branch)
set -eu
R="$(cd "$(dirname "$0")/.." && pwd)"; SLUG="${1:-}"; MSG="${2:-}"
[ -d "$R/sites/$SLUG" ] && [ -n "$MSG" ] || { echo "usage: $0 <slug> \"message\""; exit 2; }
"$R/tools/secret-scan.sh" "sites/$SLUG"
cd "$R"; git add "sites/$SLUG"
git diff --cached --quiet && { echo "nothing to commit"; exit 0; }
git commit -m "sites/$SLUG: $MSG"
