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

proc applyBitmaskToEveryByte(inputOutputFile, bitmaskFile: string) =
  ## Applies bitmask to MSB of EVERY byte in input file
  var 
    inputData = readFile(inputOutputFile)
    bitData = readFile(bitmaskFile)
    bitPos = 0

  for i in 0..<inputData.len:
    if bitPos >= bitData.len * 8:
      break  # Stop if we run out of mask bits
    
    let
      maskByte = bitPos div 8
      maskBit = 7 - (bitPos mod 8)  # MSB first
      maskValue = (bitData[maskByte].ord and (1 shl maskBit)) shr maskBit
    
    # Apply to MSB of current byte
    inputData[i] = chr((inputData[i].ord and 0x7F) or (maskValue shl 7))
    inc(bitPos)

  writeFile(inputOutputFile, inputData)
  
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
  let bitCorrection = png.replace(".png", ".bitcorr");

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

  if fileExists(bitCorrection):
    applyBitmaskToEveryByte(pal, bitCorrection)
