#!/usr/bin/env -S nim c -r --hints:off
import os
import trick
import strutils

proc parseBpp(s: string): GfxBpp =
  case s
  of "2": gfx2bpp
  of "4": gfx4bpp
  of "8": gfx8bpp
  else:
    stderr.writeLine("unsupported bpp: " & s)
    quit(1)

proc readHighBits(pngData: string): string =
  ## gXPh payload: bit i of byte i // 8 is bit 15 of palette entry i.
  var pos = 8
  while pos + 12 <= pngData.len:
    let n = (uint32(pngData[pos].ord) shl 24) or (uint32(pngData[pos + 1].ord) shl 16) or
            (uint32(pngData[pos + 2].ord) shl 8) or uint32(pngData[pos + 3].ord)
    let t = pngData[pos + 4 ..< pos + 8]
    if t == "gXPh":
      return pngData[pos + 8 ..< pos + 8 + int(n)]
    pos += 12 + int(n)
  result = ""

proc applyPaletteHighBits(palPath, highBits: string) =
  ## Sets/clears bit 15 of each stored palette word from the PNG metadata.
  var palData = readFile(palPath)
  let count = palData.len div 2
  for i in 0 ..< count:
    let bit =
      if i div 8 < highBits.len:
        (highBits[i div 8].ord shr (i mod 8)) and 1
      else:
        0
    let hi = 2 * i + 1
    palData[hi] = chr((palData[hi].ord and 0x7F) or (bit shl 7))
  writeFile(palPath, palData)
  
when isMainModule:
  let png = commandLineParams()[0]
  # Optional second argument: bit depth (default 4). The raw output
  # extension follows the depth so both formats can live side by side.
  let bppStr = if commandLineParams().len > 1: commandLineParams()[1] else: "4"
  let bpp = parseBpp(bppStr)
  # Optional third argument: number of palette entries to write.  The
  # PNG may carry a padded palette (see bintopng.nim); the stored
  # format keeps only the real entries (icons: 16, card art: 64).
  let palSize = if commandLineParams().len > 2: parseInt(commandLineParams()[2]) else: 0
  let binExt = if bpp == gfx8bpp: ".8bpp" else: ".4bpp"
  # Optional fourth argument: output path without extension (default:
  # next to the PNG).  The build writes derived bins under tmp/gfx/.
  let outBase = if commandLineParams().len > 3: commandLineParams()[3] else: png.replace(".png", "")
  createDir(parentDir(outBase))
  let bin = outBase & binExt
  let pal = outBase & ".gbapal"
  let highBits = readHighBits(readFile(png))

  var conf = GfxInfo(
    pal: @[],   # initial palette
    bpp: bpp,           # bit depth
    layout: gfxTiles,   # arrange into 8x8 tiles
  )
  # do the conversion
  # `data` is now a string containing raw pixel data
  # `conf.pal` will be populated with all the colors in the image
  let data = pngToBin(png, conf, StrictGrowth)

  # Trim (or pad) to the stored palette size before writing.
  if palSize > 0:
    while conf.pal.len < palSize:
      conf.pal.add GfxColor(0)
    if conf.pal.len > palSize:
      conf.pal = conf.pal[0 ..< palSize]

  # output to files
  writeFile(bin, data)
  writePal(pal, conf.pal)
  applyPaletteHighBits(pal, highBits)
