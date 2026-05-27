#!/usr/bin/env -S nim c -r --hints:off
import os
import trick
import nimPNG
import strutils

let bin = commandLineParams()[0];
let pal = commandLineParams()[0].replace(".bin", ".gbapal");
let pngOut = commandLineParams()[0].replace(".bin", ".png");
let bitCorrection = commandLineParams()[0].replace(".bin", ".bitcorr");
let width = parseInt(commandLineParams()[1]);

let conf = GfxInfo(
  pal: readPal(pal),
  bpp: gfx4bpp,       # bit depth
  layout: gfxTiles,   # unscramble from tile arrangement
  width: width
)
let data = readFile(bin)
let png = binToPng(data, conf)
# png.addChunktEXt(PNGKeyText(keyword: "pal_correction", text: "TEST"))
writeFile(pngOut, png)

discard os.execShellCmd("python ./tools/gencorrection.py " & pal & " " & bitCorrection)