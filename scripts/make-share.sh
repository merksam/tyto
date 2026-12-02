#!/bin/bash
# Photographs scripts/share.html into site/share.jpg, the picture shown when the site's link
# is shared. Run it again whenever share.html changes, then scripts/deploy-site.sh.
set -euo pipefail
ROOT="$(cd "$(dirname "${BASH_SOURCE[0]}")/.." && pwd)"
CHROME="${CHROME:-/Applications/Google Chrome.app/Contents/MacOS/Google Chrome}"
WORK="$(mktemp -d)"
trap 'rm -rf "$WORK"' EXIT

cd "$ROOT"
"$CHROME" --headless=new --disable-gpu --hide-scrollbars --window-size=1200,630 \
    --virtual-time-budget=3000 --screenshot="$WORK/share.png" \
    "file://$ROOT/scripts/share.html" >/dev/null 2>&1
sips -s format jpeg -s formatOptions 88 "$WORK/share.png" --out site/share.jpg >/dev/null
echo "Wrote site/share.jpg"
