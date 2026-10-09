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

## Status: extracted (as part of all tiled scenes)

The same format is used by ~550 more menu/UI scenes (largest block at
file `0x14EEF58..0x1772E14`). The three section counts are each stored
four times, which makes a reliable header check. All 558 code/data-
referenced scenes are extracted by `tools/export_scenes.py` (registry
`src/data/scenes.jsonc`): the tile sheet becomes a PNG in ROM tile
order and the palette and map pairs go to JSON, so a rebuild packs them
back verbatim with no dedup or map synthesis. Rendering a composed
screen (as the reference decoder does) is left to viewers.
