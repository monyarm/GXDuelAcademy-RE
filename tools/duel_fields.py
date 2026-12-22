#!/usr/bin/env python3
"""Duel field mats: the playmat background of the duel screen, one design
per active field spell (index 0 = no field spell, then the Field spells
in card.json order) and three board layouts sharing one map each.

ROM (file offsets):
  0x10BDE20  table, one pointer per design, to its record
  record     3 pointers (layout 0..2) to the tile blocks that follow it;
             a block has as many 4bpp tiles as its layout's map uses
  0x11049D0  table, one pointer per design -> 16-color palette (bank 8)
  0x1104C7C  table, one pointer per layout -> 30x20 map (shared by all
             designs; also read by the field-mode loaders F_0807AACC ...)
Map entry tile t (bits 0-9, 0 = empty) draws block tile t - 1.  The maps
are src/png/duel_fields/maps.json (layout -> u16 entries as hex strings,
extracted when missing) and are emitted as duel_field_maps.S.

  python3 tools/duel_fields.py export [--force] -> src/png/duel_fields/<design>/<layout>.png
  python3 tools/duel_fields.py format           -> tmp/generated/duel_fields.S
PNG = the composed 240x160 layout, pixel index = color (0 transparent),
palette bit 15 in its gXPh chunk; <layout>.json lists tiles the map never
shows ("hidden_tiles")."""

import json
import os
import struct
import sys

sys.path.insert(0, os.path.dirname(os.path.abspath(__file__)))

from gxda import asmout, cards, cdata, paths, pngio, region_offsets, rom  # noqa: E402
from gxda.scenes import rgb  # noqa: E402

DESIGNS, PALETTES, MAPS = 0x10BDE20, 0x11049D0, 0x1104C7C
COLS, ROWS = 30, 20
DIR = os.path.join(paths.PNG_DIR, 'duel_fields')


def _region():
    region = rom.current_region()
    return region, region_offsets.offsets_for(region)


def _w(off: int, raw: bool = False) -> int:
    region, _ = _region()
    if raw:
        return struct.unpack('<I', rom.read_region(region, off, 4))[0]
    return struct.unpack('<I', rom.read(off, 4))[0]


def designs() -> list[str]:
    names = ['_none'] + [c['name'] for c in cards.load() if c['stats'].get('type') == 'Field']
    _, offs = _region()
    designs_off = offs.map_offset(DESIGNS)
    first = _w(designs_off, raw=True) - paths.ROM_BASE
    assert len(names) == (first - designs_off) // 4, 'field spell count does not match the ROM table'
    return names


MAPS_JSON = os.path.join(DIR, 'maps.json')
LAYOUTS = 3


def maps() -> list[list[int]]:
    if not os.path.exists(MAPS_JSON):
        region, offs = _region()
        maps_off = offs.map_offset(MAPS)
        ms = [list(struct.unpack(f'<{COLS * ROWS}H', rom.read_region(region, _w(maps_off + 4 * v, raw=True) - paths.ROM_BASE, 2 * COLS * ROWS)))
              for v in range(LAYOUTS)]
        os.makedirs(DIR, exist_ok=True)
        with open(MAPS_JSON, 'w', encoding='utf-8') as f:
            json.dump([[f'{e:04X}' for e in m] for m in ms], f)
    with open(MAPS_JSON, encoding='utf-8') as f:
        return [[int(e, 16) for e in m] for m in json.load(f)]


def _cell(e: int, tile: bytes, x: int, y: int) -> int:
    sx, sy = (7 - x if e >> 10 & 1 else x), (7 - y if e >> 11 & 1 else y)
    return tile[(sy * 8 + sx) // 2] >> 4 * (sx & 1) & 15


def export(force: bool) -> None:
    region, offs = _region()
    designs_off = offs.map_offset(DESIGNS)
    palettes_off = offs.map_offset(PALETTES)
    ms = maps()
    for d, name in enumerate(designs()):
        rec = _w(designs_off + 4 * d, raw=True) - paths.ROM_BASE
        pal = struct.unpack('<16H', rom.read_region(region, _w(palettes_off + 4 * d, raw=True) - paths.ROM_BASE, 32))
        os.makedirs(os.path.join(DIR, name), exist_ok=True)
        for v, m in enumerate(ms):
            png = os.path.join(DIR, name, f'{v}.png')
            if not force and os.path.exists(png):
                continue
            n = max(e & 0x3FF for e in m)
            block = rom.read_region(region, _w(rec + 4 * v, raw=True) - paths.ROM_BASE, 32 * n)
            tiles = [block[32 * k:32 * k + 32] for k in range(n)]
            px = bytearray(COLS * 8 * ROWS * 8)
            for i, e in enumerate(m):
                if e & 0x3FF:
                    for p in range(64):
                        px[((i // COLS) * 8 + p // 8) * COLS * 8 + (i % COLS) * 8 + p % 8] = \
                            _cell(e, tiles[(e & 0x3FF) - 1], p % 8, p // 8)
            pngio.write_indexed(png, COLS * 8, ROWS * 8, bytes(px), [rgb(c) for c in pal],
                                transparent=[0], high_bits=pngio.pack_high_bits(pal))
            shown = {e & 0x3FF for e in m}
            with open(png[:-4] + '.json', 'w', encoding='utf-8') as f:
                json.dump({'hidden_tiles': {str(k): tiles[k].hex() for k in range(n) if k + 1 not in shown}}, f)


def _tiles(png: str, m: list[int]) -> tuple[bytes, list[int]]:
    """(tile block, palette) rebuilt from one layout image."""
    im = pngio.Image(png)
    assert im.ctype == 3 and (im.w, im.h) == (COLS * 8, ROWS * 8), png
    with open(png[:-4] + '.json', encoding='utf-8') as f:
        side = json.load(f)
    n = max(e & 0x3FF for e in m)
    tiles = [bytes.fromhex(side['hidden_tiles'][str(k)]) if str(k) in side['hidden_tiles'] else None
             for k in range(n)]
    for i, e in enumerate(m):
        k = (e & 0x3FF) - 1
        if k < 0 or tiles[k] is not None:
            continue
        nib = [0] * 64
        for p in range(64):
            x, y = p % 8, p // 8
            v = im.value((i % COLS) * 8 + x, (i // COLS) * 8 + y)[0]
            assert v < 16, f'{png}: color index {v} beyond the 16-color palette'
            nib[(7 - y if e >> 11 & 1 else y) * 8 + (7 - x if e >> 10 & 1 else x)] = v
        tiles[k] = bytes(nib[j] | nib[j + 1] << 4 for j in range(0, 64, 2))
    pal = [im.palette_word(i) for i in range(16)]
    return b''.join(tiles), pal


def fmt() -> None:
    export(False)
    ms = maps()
    names = designs()
    out = cdata.CData()
    labels = [f'duel_field_{d}' for d in range(len(names))]
    out.label('duel_field_designs').expr_words(
        [f'(u32){x}' for x in labels], labels)
    pals = []
    for d, name in enumerate(names):
        labels = [f'duel_field_{d}_layout_{v}' for v in range(3)]
        out.label(f'duel_field_{d}').expr_words(
            [f'(u32){x}' for x in labels], labels)
        for v, m in enumerate(ms):
            block, pal = _tiles(os.path.join(DIR, name, f'{v}.png'), m)
            assert v == 0 or pal == pals[-1], f'{name}: layouts use different palettes'
            if v == 0:
                pals.append(pal)
            out.label(f'duel_field_{d}_layout_{v}').bytes(block)
    labels = [f'duel_field_{d}_palette' for d in range(len(names))]
    out.label('duel_field_palettes').expr_words(
        [f'(u32){x}' for x in labels], labels)
    for d, pal in enumerate(pals):
        out.label(f'duel_field_{d}_palette').hwords16(pal)
    asmout.write_file(paths.generated('c_src/duel_fields.c'),
                      out.render('duel_fields.py'))
    mw = cdata.CData()
    labels = [f'duel_field_map_{v}' for v in range(len(ms))]
    mw.label('duel_field_maps').expr_words(
        [f'(u32){x}' for x in labels], labels)
    for v, m in enumerate(ms):
        mw.label(f'duel_field_map_{v}').hwords16(m)
    asmout.write_file(paths.generated('c_src/duel_field_maps.c'),
                      mw.render('duel_fields.py'))


if __name__ == '__main__':
    if sys.argv[1] == 'export':
        export('--force' in sys.argv)
    else:
        fmt()
