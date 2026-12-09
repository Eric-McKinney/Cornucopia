#!/usr/bin/env bash

row_width=5
sprite_sheet_name="atlas.png"

magick montage "$@" -geometry +0+0 -tile "${row_width}x" -background none "assets/1x/$sprite_sheet_name"
magick assets/1x/atlas.png -filter point -resize 200% "assets/2x/$sprite_sheet_name"
