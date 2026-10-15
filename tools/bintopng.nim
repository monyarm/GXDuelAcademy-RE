#!/usr/bin/env -S nim c -r --hints:off
import os
import trick
import nimPNG
import strutils

proc parseBpp(s: string): GfxBpp =
  case s
  of "2": gfx2bpp
  of "4": gfx4bpp
  of "8": gfx8bpp
  else:
    stderr.writeLine("unsupported bpp: " & s)
    quit(1)

proc binToPngExact(data: sink string, conf: GfxInfo): PNG[string] =
  ## Same conversion as trick.binToPng, but disables nimPNG's
  ## autoChooseColor so the stored palette and pixel indices survive
  ## the round-trip byte-exactly (padding included).
  var encoder = makePNGEncoder()
  var colorMode = newColorMode(LCT_PALETTE, ord(conf.bpp))
  # copy palette from bgr555 to rgba32 (same expansion as trick: *256/32)
  for color in conf.pal:
    colorMode.addPalette(
      (color.r * 256) div 32,
      (color.g * 256) div 32,
      (color.b * 256) div 32,
      255   # opaque: color 0 transparency is set by the exporters that want it
    )
  encoder.modeIn = colorMode
  encoder.modeOut = colorMode
  encoder.autoConvert = false

  let numPixels = data.len * (8 div ord(conf.bpp))
  let width = conf.width
  let height = numPixels div width

  var pngData: string
  case conf.layout:
    of gfxTiles:
      pngData = newString(data.len)
      for i, j in tileEncode(width, height, conf.bpp):
        pngData[j] = data[i]
    of gfxBitmap:
      pngData = data

  # correct pixel endianness within bytes
  case conf.bpp
  of gfx2bpp:
    for abcd in mitems(pngData):
      abcd = swap2bpp(abcd.uint8).char
  of gfx4bpp:
    for ab in mitems(pngData):
      ab = swap4bpp(ab.uint8).char
  of gfx8bpp:
    discard   # nothing to do

  result = encodePNG(pngData, width, height, encoder)

when isMainModule:
  let bin = commandLineParams()[0]
  let palPath = commandLineParams()[0].replace(".bin", ".gbapal")
  let pngOut = commandLineParams()[0].replace(".bin", ".png")
  let bitCorrection = commandLineParams()[0].replace(".bin", ".bitcorr")
  let width = parseInt(commandLineParams()[1])
  # Optional third argument: bit depth (default 4, matching the icon tiles).
  let bpp = if commandLineParams().len > 2: parseBpp(commandLineParams()[2]) else: gfx4bpp

  var conf = GfxInfo(
    pal: readPal(palPath),
    bpp: bpp,           # bit depth
    layout: gfxTiles,   # unscramble from tile arrangement
    width: width
  )
  # Pad the palette to the full depth so pixel indices beyond the stored
  # palette size survive the PNG round-trip (the engine treats them as
  # black padding; PIL does the same when rendering).  pngtobin trims
  # them back off when writing the .gbapal.
  let fullPal = 1 shl ord(bpp)
  while conf.pal.len < fullPal:
    conf.pal.add 0.GfxColor

  let data = readFile(bin)
  let png = binToPngExact(data, conf)
  writeFile(pngOut, png)

  discard os.execShellCmd("python ./tools/gencorrection.py " &
                          quoteShell(palPath) & " " & quoteShell(bitCorrection))
