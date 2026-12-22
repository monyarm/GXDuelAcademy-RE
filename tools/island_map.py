#!/usr/bin/env python3
"""Island map panorama: a 512x256 4bpp picture of the academy island per
time of day, streamed column by column while it scrolls (_F_080EC098 /
_F_080EBFF8).

ROM (file offsets), period p in gxda.locations.PERIODS order:
  0x173E920  3 words: column-list per period (64 pointers each, at
             0x173E944), then 3 palette pointers, then 3 bank-map pointers
  per period, 16-byte aligned, in this order:
    bank map  {u32 0x1000, 64x32 u16}: cell index | palette bank << 12
    palette   240 BGR555 colors (15 banks), no header
    columns   64 x {u32 0x400, 32 4bpp tiles top to bottom}

  python3 tools/island_map.py export [--force]  -> src/png/island_map/<Period>.png
  python3 tools/island_map.py format           -> tmp/generated/island_map.S
PNG index = bank * 16 + pixel; every 8x8 cell must keep to one bank;
palette bit 15 is kept in the PNG's gXPh chunk."""

import os
import struct
import sys

sys.path.insert(0, os.path.dirname(os.path.abspath(__file__)))

from gxda import asmout, cdata, locations, paths, pngio, region_offsets, rom  # noqa: E402
from gxda.scenes import rgb  # noqa: E402

ROOT = 0x173E920
COLS, ROWS, COLORS = 64, 32, 240
DIR = os.path.join(paths.PNG_DIR, 'island_map')


def _w(off: int, raw: bool = False) -> int:
    if raw:
        return struct.unpack('<I', rom.read_region(rom.current_region(), off, 4))[0]
    return struct.unpack('<I', rom.read(off, 4))[0]


def _png(period: str) -> str:
    return os.path.join(DIR, locations.PERIOD_LABELS[period] + '.png')


def export(force: bool) -> None:
    os.makedirs(DIR, exist_ok=True)
    region = rom.current_region()
    offs = region_offsets.offsets_for(region)
    root = offs.map_offset(ROOT)
    for p, period in enumerate(locations.PERIODS):
        if not force and os.path.exists(_png(period)):
            continue
        col_table = _w(root + 4 * p, raw=True) - paths.ROM_BASE
        cols = [_w(col_table + 4 * i, raw=True) - paths.ROM_BASE for i in range(COLS)]
        pal = struct.unpack(f'<{COLORS}H', rom.read_region(region, _w(root + 12 + 4 * p, raw=True) - paths.ROM_BASE, 2 * COLORS))
        bank_map = _w(root + 24 + 4 * p, raw=True) - paths.ROM_BASE
        cells = struct.unpack(f'<{COLS * ROWS}H', rom.read_region(region, bank_map + 4, 2 * COLS * ROWS))
        assert all(c & 0xFFF == i for i, c in enumerate(cells))
        w = COLS * 8
        px = bytearray(w * ROWS * 8)
        for col, off in enumerate(cols):
            data = rom.read_region(region, off + 4, 32 * ROWS)
            for row in range(ROWS):
                bank = cells[row * COLS + col] >> 12
                for i in range(64):
                    v = data[32 * row + i // 2] >> 4 * (i & 1) & 15
                    px[(row * 8 + i // 8) * w + col * 8 + i % 8] = bank * 16 + v
        pngio.write_indexed(_png(period), w, ROWS * 8, bytes(px), [rgb(c) for c in pal],
                            high_bits=pngio.pack_high_bits(pal))


def fmt() -> None:
    export(False)
    out = cdata.CData()
    periods = [locations.PERIOD_LABELS[p].lower() for p in locations.PERIODS]
    for label, suffix in (('island_map_columns', 'columns'),
                          ('island_map_palettes', 'palette'),
                          ('island_map_banks', 'banks')):
        labels = [f'island_map_{p}_{suffix}' for p in periods]
        out.label(label).expr_words([f'(u32){x}' for x in labels], labels)
    for p in periods:
        labels = [f'island_map_{p}_column_{i}' for i in range(COLS)]
        out.label(f'island_map_{p}_columns').expr_words(
            [f'(u32){x}' for x in labels], labels)
    for period, p in zip(locations.PERIODS, periods):
        im = pngio.Image(_png(period))
        assert (im.w, im.h) == (COLS * 8, ROWS * 8) and im.ctype == 3, _png(period)
        banks, cols = [], [bytearray() for _ in range(COLS)]
        for row in range(ROWS):
            for col in range(COLS):
                vals = [im.value(col * 8 + i % 8, row * 8 + i // 8)[0] for i in range(64)]
                bank = vals[0] >> 4
                assert all(v >> 4 == bank for v in vals), f'{_png(period)}: cell {col},{row} mixes banks'
                banks.append(bank << 12 | row * COLS + col)
                cols[col] += bytes(vals[i] & 15 | (vals[i + 1] & 15) << 4 for i in range(0, 64, 2))
        out.balign(16).label(f'island_map_{p}_banks').words32([2 * len(banks)]).hwords16(banks)
        out.balign(16).label(f'island_map_{p}_palette').hwords16(
            [im.palette_word(i) for i in range(COLORS)])
        for i, data in enumerate(cols):
            out.balign(16).label(f'island_map_{p}_column_{i}').words32([len(data)]).bytes(data)
    asmout.write_file(paths.generated('c_src/island_map.c'),
                      out.render('island_map.py'))


if __name__ == '__main__':
    if sys.argv[1] == 'export':
        export('--force' in sys.argv)
    else:
        fmt()
