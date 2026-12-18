#!/bin/sh
# Render an SVG diagram to PNG with a headless Chromium-family browser.
# Usage: render.sh diagram.svg [width height]   (default 1200 1200)
# Writes diagram.png next to the SVG and prints its path.
set -eu
dir=$(cd "$(dirname "$1")" && pwd)
svg="$dir/$(basename "$1")"
[ -f "$svg" ] || { echo "no such file: $1" >&2; exit 1; }
w=${2:-1200}
h=${3:-1200}
png="${svg%.svg}.png"
for b in "/Applications/Brave Browser.app/Contents/MacOS/Brave Browser" \
         "/Applications/Google Chrome.app/Contents/MacOS/Google Chrome" \
         "/Applications/Chromium.app/Contents/MacOS/Chromium"; do
  [ -x "$b" ] || continue
  "$b" --headless --disable-gpu --hide-scrollbars --force-device-scale-factor=1 \
       --window-size="$w,$h" --screenshot="$png" "file://$svg" >/dev/null 2>&1 || true
  if [ -s "$png" ]; then echo "$png"; exit 0; fi
done
echo "render failed: no Brave/Chrome/Chromium found" >&2
exit 1
