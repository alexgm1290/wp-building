#!/usr/bin/env bash
# Scaffold sites/<slug>/ from sites/_template. usage: tools/new-site.sh <slug> "<Client name>" [url] [role]
set -eu
R="$(cd "$(dirname "$0")/.." && pwd)"
SLUG="${1:-}"; NAME="${2:-}"; URL="${3:-https://example.com}"; ROLE="${4:-sandbox}"
[[ "$SLUG" =~ ^[a-z0-9][a-z0-9-]*$ ]] && [ -n "$NAME" ] || { echo "usage: $0 <slug-lowercase-dashes> \"Client name\" [url] [sandbox|staging|live]"; exit 2; }
case "$ROLE" in sandbox|staging|live|blueprint) ;; *) echo "bad role $ROLE"; exit 2;; esac
D="$R/sites/$SLUG"; [ ! -e "$D" ] || { echo "exists: sites/$SLUG"; exit 1; }
cp -r "$R/sites/_template" "$D"
DATE="$(date +%F)"
find "$D" -type f -exec sed -i "s|{{SLUG}}|$SLUG|g; s|{{NAME}}|$NAME|g; s|{{DATE}}|$DATE|g" {} +
sed -i "s|\"url\": \"https://example.com\"|\"url\": \"$URL\"|; s|\"role\": \"sandbox\"|\"role\": \"$ROLE\"|" "$D/site.json"
echo "created sites/$SLUG. Next: fill README brief + site.json, then tools/site-commit.sh $SLUG \"onboard $NAME\""
