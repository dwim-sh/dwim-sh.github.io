#!/bin/sh
# Takes the screenshots of the welcome in the guide: docs/welcome.png,
# docs/welcome-cloud.png and docs/welcome-server.png.
#
# It needs vhs, ImageMagick, the JetBrains Mono font, and dwim on PATH.
# dwim shows the welcome only the first time it is run, so the session
# runs with a new, empty home directory, and with no key in the
# environment.
#
# The screenshots are 1800x1200, twice the size the page shows them at,
# with the window bar of the demo on the home page.
set -eu

cd "$(dirname "$0")"
site=$(cd .. && pwd)
dwim=$(command -v dwim)
work=$(mktemp -d)
trap 'rm -rf "$work"' EXIT

mkdir "$work/home" "$work/bin"
ln -s "$dwim" "$work/bin/dwim"
sed "s|@HOME@|$work/home PATH=$work/bin:\$PATH|" welcome.tape > "$work/welcome.tape"
(cd "$work" && vhs welcome.tape)

magick -size 1800x1200 xc:'#161615' \
    -fill '#ff5f57' -draw 'circle 36,36 47,36' \
    -fill '#febc2e' -draw 'circle 72,36 83,36' \
    -fill '#28c840' -draw 'circle 108,36 119,36' "$work/bar.png"
for shot in welcome welcome-cloud welcome-server; do
    magick "$work/bar.png" "$work/shots/$shot.png" -geometry +0+72 -composite \
        -strip -depth 8 -define png:compression-level=9 "$site/docs/$shot.png"
done
