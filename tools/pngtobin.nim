#!/usr/bin/env -S nim c -r --hints:off
import os
import trick
import strutils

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
  let png = commandLineParams()[0];
  let bin = commandLineParams()[0].replace(".png", ".4bpp");
  let pal = commandLineParams()[0].replace(".png", ".gbapal");
  let bitCorrection = commandLineParams()[0].replace(".png", ".bitcorr");

  var conf = GfxInfo(
    pal: @[],   # initial palette
    bpp: gfx4bpp,       # bit depth
    layout: gfxTiles,   # arrange into 8x8 tiles
  )

  # do the conversion
  # `data` is now a string containing raw pixel data
  # `conf.pal` will be populated with all the colors in the image
  let data = pngToBin(png, conf, StrictGrowth)

  # output to files
  writeFile(bin, data)
  writePal(pal, conf.pal)

  if fileExists(bitCorrection):
    applyBitmaskToEveryByte(pal, bitCorrection)