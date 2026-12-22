#!/bin/bash
# Renders design/cards.html to assets/*.png with headless Chrome (needs internet for the fonts).
cd "$(dirname "$0")" || exit 1
chrome="${CHROME:-/Applications/Google Chrome.app/Contents/MacOS/Google Chrome}"
shot() {
  local tmp; tmp=$(mktemp -d)
  "$chrome" --headless=new --user-data-dir="$tmp" --no-first-run --hide-scrollbars --allow-file-access-from-files \
    --default-background-color=00000000 --virtual-time-budget=8000 --window-size="$2" \
    --screenshot="$PWD/../assets/$1.png" "file://${PWD// /%20}/cards.html#$1" 2>/dev/null
}
for c in hero-light hero-dark; do shot $c 1696,600 & done
for c in jaeiro poolak aydee streak; do shot $c 860,660 & done
shot snappfood 1720,320 &
wait
