# Card pile backgrounds (duel screen card-zone art)

## ROM layout (parsed successfully against `original.gba`; bus addresses)

- `0x092515F4` — root table, 8 words -> 8 pile entries.  NOT raw
  bitmaps: each entry is a packed tiled-scene:
  - u16 `pal_n`, 6 bytes (0x2b/0x30 filler), `pal_n` BGR555 colors
    (missing entries default to 0x7C1F magenta)
  - u16 `tile_count`, 6 bytes, then `tile_count` 4bpp tiles (32 B each)
  - u16 `num_pairs`, 6 bytes, then `num_pairs` {u16 src, u16 dst}
    screen-map pairs; src encodes a position, dst encodes
    tile index (0..1023) + hflip (bit 10) + vflip (bit 11) + palette
    bank (bits 12-15, +16 per bank)
  - entries are not word-aligned and ~0x3CCE apart
- Observed: 43-48 colors, 408 tiles, 600 pairs per entry.
- Code references: 8 loads clustered at `0x08085E3C..0x08085EFC`.

Decoder exists in the reference toolchain
(`RE/PreviousGames/repos/yugiohgx-da/src/ygogxda/rom.py`,
`_decode_card_pile`); it crops the used screen area and renders with
palette banks.

## Status: NOT extracted

Deliberately skipped for the PNG-source-of-truth pipeline: re-encoding
an edited PNG would require reimplementing tile dedup + sparse screen
map synthesis, and the region is only ~160 KB.  The area stays inside
the main.S incbin range.  Revisit if pile art editing is ever needed.
