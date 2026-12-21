#!/usr/bin/env -S nim c -r --hints:off
import os
import trick
import nimPNG
import strutils
import streams

proc crc32(s: string): uint32 =
  var crc = 0xFFFFFFFF'u32
  for ch in s:
    crc = crc xor uint32(ch.ord)
    for _ in 0..7:
      if (crc and 1'u32) != 0:
        crc = (crc shr 1) xor 0xEDB88320'u32
      else:
        crc = crc shr 1
  result = crc xor 0xFFFFFFFF'u32

proc be32(v: uint32): string =
  result = newString(4)
  result[0] = chr((v shr 24) and 0xFF)
  result[1] = chr((v shr 16) and 0xFF)
  result[2] = chr((v shr 8) and 0xFF)
  result[3] = chr(v and 0xFF)

proc makeChunk(kind, data: string): string =
  result = be32(uint32(data.len)) & kind & data & be32(crc32(kind & data))

proc insertChunkAfterPlte(png, kind, data: string): string =
  var buf = png[0 ..< 8]
  var pos = 8
  while pos < png.len:
    let n = (uint32(png[pos].ord) shl 24) or (uint32(png[pos + 1].ord) shl 16) or
            (uint32(png[pos + 2].ord) shl 8) or uint32(png[pos + 3].ord)
    let t = png[pos + 4 ..< pos + 8]
    let endPos = pos + 12 + int(n)
    buf.add(png[pos ..< endPos])
    if t == "PLTE":
      buf.add(makeChunk(kind, data))
    pos = endPos
  result = buf

proc paletteHighBits(rawPal: string): string =
  ## gXPh payload: bit i of byte i // 8 is bit 15 of palette word i.
  let count = rawPal.len div 2
  var buf = newString((count + 7) div 8)
  for i in 0 ..< count:
    if (rawPal[2 * i + 1].ord and 0x80) != 0:
      let b = i div 8
      buf[b] = chr(buf[b].ord or (1 shl (i mod 8)))
  while buf.len > 0 and buf[^1].ord == 0:
    buf.setLen(buf.len - 1)
  result = buf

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
  var stream = newStringStream()
  png.writeChunks(stream)
  var pngData = stream.data
  let highBits = paletteHighBits(readFile(palPath))
  if highBits.len > 0:
    pngData = insertChunkAfterPlte(pngData, "gXPh", highBits)
  writeFile(pngOut, pngData)
