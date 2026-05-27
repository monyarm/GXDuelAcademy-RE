#!/bin/bash
for i in "$1"/*.bin; do
    ./tools/bintopng.nim "$i" "$2"
    ./tools/pngtobin.nim "${i%.*}".png
done
