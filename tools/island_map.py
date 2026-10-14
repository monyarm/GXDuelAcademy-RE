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
PNG index = bank * 16 + pixel; every 8x8 cell must keep to one bank.
As for the other composed tile images, a <Period>.json sidecar lists the
palette entries with bit 15 set ("palette_high_bits"), which a PNG cannot
hold."""

import json
import os
import struct
import sys

sys.path.insert(0, os.path.dirname(os.path.abspath(__file__)))

from gxda import asmout, locations, paths, pngio, rom  # noqa: E402
from gxda.scenes import bgr, rgb  # noqa: E402

ROOT = 0x173E920
COLS, ROWS, COLORS = 64, 32, 240
DIR = os.path.join(paths.PNG_DIR, 'island_map')


def _w(off: int) -> int:
    return struct.unpack('<I', rom.read(off, 4))[0]


def _png(period: str) -> str:
    return os.path.join(DIR, locations.PERIOD_LABELS[period] + '.png')


def export(force: bool) -> None:
    os.makedirs(DIR, exist_ok=True)
    for p, period in enumerate(locations.PERIODS):
        if not force and os.path.exists(_png(period)):
            continue
        cols = [_w(_w(ROOT + 4 * p) - paths.ROM_BASE + 4 * i) - paths.ROM_BASE for i in range(COLS)]
        pal = struct.unpack(f'<{COLORS}H', rom.read(_w(ROOT + 12 + 4 * p) - paths.ROM_BASE, 2 * COLORS))
        bank_map = _w(ROOT + 24 + 4 * p) - paths.ROM_BASE
        cells = struct.unpack(f'<{COLS * ROWS}H', rom.read(bank_map + 4, 2 * COLS * ROWS))
        assert all(c & 0xFFF == i for i, c in enumerate(cells))
        with open(_png(period)[:-4] + '.json', 'w', encoding='utf-8') as f:
            json.dump({'palette_high_bits': [i for i, c in enumerate(pal) if c & 0x8000]}, f)
        w = COLS * 8
        px = bytearray(w * ROWS * 8)
        for col, off in enumerate(cols):
            data = rom.read(off + 4, 32 * ROWS)
            for row in range(ROWS):
                bank = cells[row * COLS + col] >> 12
                for i in range(64):
                    v = data[32 * row + i // 2] >> 4 * (i & 1) & 15
                    px[(row * 8 + i // 8) * w + col * 8 + i % 8] = bank * 16 + v
        pngio.write_indexed(_png(period), w, ROWS * 8, bytes(px), [rgb(c) for c in pal])


def fmt() -> None:
    export(False)
    out = asmout.Writer().raw(asmout.header('island_map.py'))
    periods = [locations.PERIOD_LABELS[p].lower() for p in locations.PERIODS]
    out.label('island_map_columns').words([f'island_map_{p}_columns' for p in periods])
    out.label('island_map_palettes').words([f'island_map_{p}_palette' for p in periods])
    out.label('island_map_banks').words([f'island_map_{p}_banks' for p in periods])
    for p in periods:
        out.label(f'island_map_{p}_columns').words([f'island_map_{p}_column_{i}' for i in range(COLS)])
    for period, p in zip(locations.PERIODS, periods):
        im = pngio.Image(_png(period))
        with open(_png(period)[:-4] + '.json', encoding='utf-8') as f:
            high = set(json.load(f)['palette_high_bits'])
        assert (im.w, im.h) == (COLS * 8, ROWS * 8) and im.ctype == 3, _png(period)
        banks, cols = [], [bytearray() for _ in range(COLS)]
        for row in range(ROWS):
            for col in range(COLS):
                vals = [im.value(col * 8 + i % 8, row * 8 + i // 8)[0] for i in range(64)]
                bank = vals[0] >> 4
                assert all(v >> 4 == bank for v in vals), f'{_png(period)}: cell {col},{row} mixes banks'
                banks.append(bank << 12 | row * COLS + col)
                cols[col] += bytes(vals[i] & 15 | (vals[i + 1] & 15) << 4 for i in range(0, 64, 2))
        out.balign(16).label(f'island_map_{p}_banks').words([2 * len(banks)]).hwords(banks)
        out.balign(16).label(f'island_map_{p}_palette').hwords(
            [bgr(*c) | (0x8000 if i in high else 0) for i, c in enumerate(im.palette[:COLORS])])
        for i, data in enumerate(cols):
            out.balign(16).label(f'island_map_{p}_column_{i}').words([len(data)]).bytes(data)
    asmout.write_file(paths.generated('island_map.S'), out.text())


if __name__ == '__main__':
    if sys.argv[1] == 'export':
        export('--force' in sys.argv)
    else:
        fmt()
