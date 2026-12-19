#!/bin/sh
# Records the demo on the home page and encodes it: demo.webm and
# demo.mp4, which the page plays, demo.gif, which the README of dwim
# links, and poster.png, the last frame.
#
# It needs vhs, ffmpeg with libvpx-vp9 and libopenh264, ImageMagick, the
# JetBrains Mono font, dwim on PATH, and a key to OpenRouter. The session
# runs in ~/slugify, a copy of demo/slugify, which it replaces.
#
# The recording is 1800x1200, twice the size the page shows it at, so
# the text stays sharp on a high-density screen. vhs writes the frames
# and ffmpeg puts them on the window bar, because vhs encodes its own
# video with libx264, which not every ffmpeg has.
set -eu

cd "$(dirname "$0")"
site=$(cd .. && pwd)
work=$(mktemp -d)
trap 'rm -rf "$work"' EXIT

rm -rf ~/slugify
cp -r slugify ~/slugify
cp demo.tape "$work/"
(cd "$work" && vhs demo.tape)
rm -rf ~/slugify

frames=$(ls "$work"/frames/frame-text-*.png | wc -l)
magick -size 1800x1200 xc:'#161615' \
    -fill '#ff5f57' -draw 'circle 36,36 47,36' \
    -fill '#febc2e' -draw 'circle 72,36 83,36' \
    -fill '#28c840' -draw 'circle 108,36 119,36' "$work/bar.png"
at='x=(W-w)/2:y=72+(H-72-h)/2'
ffmpeg -v error -y -loop 1 -framerate 30 -i "$work/bar.png" \
    -framerate 30 -i "$work/frames/frame-text-%05d.png" \
    -framerate 30 -i "$work/frames/frame-cursor-%05d.png" \
    -filter_complex "[0][1]overlay=$at[a];[a][2]overlay=$at,format=rgb24" \
    -frames:v "$frames" -c:v ffv1 "$work/master.mkv"

ffmpeg -v error -y -i "$work/master.mkv" -c:v libvpx-vp9 -crf 20 -b:v 0 \
    -tune-content screen -row-mt 1 -cpu-used 1 -g 300 -pix_fmt yuv420p \
    "$site/demo.webm"
ffmpeg -v error -y -i "$work/master.mkv" -c:v libopenh264 -b:v 2500k \
    -pix_fmt yuv420p -movflags +faststart "$site/demo.mp4"
ffmpeg -v error -y -i "$work/master.mkv" -filter_complex \
    "fps=15,scale=1440:960:flags=lanczos,split[a][b];[a]palettegen=max_colors=64:stats_mode=full[p];[b][p]paletteuse=dither=none:diff_mode=rectangle" \
    "$site/demo.gif"
ffmpeg -v error -y -sseof -0.1 -i "$work/master.mkv" -frames:v 1 "$site/poster.png"
