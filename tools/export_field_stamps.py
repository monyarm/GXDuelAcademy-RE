#!/usr/bin/env python3
"""Extract the duel-field BG tile stamps into src/data/field_stamps.json
(committed source data, ROM-derived).  They place the tiles of each field zone's card
graphic into the BG map at 0x06000800, one set per field mode (a: _F_0807ABF4,
b: _F_0807CB74, c: _F_0807F51C):

  pieces  tile lists [[x, y, tile], ...] ({u8 x, u8 y, u16 tile}; the tile
          gets +0xD0 and the palette when drawn); mode b's pieces are per
          player and start with a u16 record count, modes a / c have 6 or 9
          (a) / 12 or 16 (c) records, by zone slot (slots 0-19 the smaller)
  areas   per player 15 x {u16 map position, u8 width, u8 height}
  map     per player 55 zone slots x u16 {bits 0-9 piece offset in u16s,
          10-11 flip (h, v), 12-15 area}, here [piece number, flip, area]

ROM (file offsets): a pieces 0x17EC6F0, areas 0x17EC87C, map 0x17EC8F4;
b pieces 0x17EC9D0 / 0x17ED06E, their pointer table 0x17ED434, areas
0x17ED43C, map 0x17ED4B4; c pieces 0x17ED590, areas 0x17ED880, map
0x17ED8F8 (ends 0x17ED9D4).  Never overwrites unless --force."""

import json
import os
import re
import struct
import sys

sys.path.insert(0, os.path.dirname(os.path.abspath(__file__)))

from gxda import paths, rom  # noqa: E402

OUT = os.path.join(paths.DATA_DIR, 'field_stamps.json')
# mode -> (piece blobs (start, end), counted pieces, areas, map, slot sizes)
MODES = {
    'a': ([(0x17EC6F0, 0x17EC87C)], False, 0x17EC87C, 0x17EC8F4, (6, 9)),
    'b': ([(0x17EC9D0, 0x17ED06E), (0x17ED06E, 0x17ED434)], True, 0x17ED43C, 0x17ED4B4, None),
    'c': ([(0x17ED590, 0x17ED880)], False, 0x17ED880, 0x17ED8F8, (12, 16)),
}
PLAYERS, AREAS, SLOTS, SMALL_SLOTS = 2, 15, 55, 20


def _pieces(blob: bytes, starts: list, sizes: dict | None) -> list:
    out = []
    for o in starts:
        if sizes is None:
            n = struct.unpack_from('<H', blob, o)[0]
            o += 2
        else:
            n = sizes[o]
        out.append([list(struct.unpack_from('<BBH', blob, o + 4 * k)) for k in range(n)])
    return out


def extract() -> dict:
    out = {}
    for mode, (blobs, counted, areas_at, map_at, slot_sizes) in MODES.items():
        raw = [list(struct.unpack('<55H', rom.read(map_at + 110 * p, 110))) for p in range(PLAYERS)]
        m = {'areas': [[list(struct.unpack('<HBB', rom.read(areas_at + 60 * p + 4 * k, 4)))
                        for k in range(AREAS)] for p in range(PLAYERS)]}
        piece_lists = []
        for b, (start, end) in enumerate(blobs):
            rows = raw if len(blobs) == 1 else [raw[b]]
            offs = {}
            for row in rows:
                for i, e in enumerate(row):
                    offs.setdefault((e & 0x3FF) * 2, set()).add(
                        None if counted else slot_sizes[i >= SMALL_SLOTS])
            starts = sorted(offs)
            sizes = None if counted else {o: s.pop() for o, s in offs.items()}
            piece_lists.append((_pieces(rom.read(start, end - start), starts, sizes), starts))
        m['map'] = [[[piece_lists[p if len(blobs) > 1 else 0][1].index((e & 0x3FF) * 2), e >> 10 & 3, e >> 12]
                     for e in row] for p, row in enumerate(raw)]
        m['pieces'] = [pl for pl, _ in piece_lists] if len(blobs) > 1 else piece_lists[0][0]
        out[mode] = m
    return out


def main() -> int:
    if os.path.exists(OUT) and '--force' not in sys.argv:
        return 0
    text = json.dumps(extract(), indent=1)
    text = re.sub(r'\[\s+(\d+),\s+(\d+),\s+(\d+)\s+\]', r'[\1, \2, \3]', text)
    with open(OUT, 'w', encoding='utf-8') as f:
        f.write(text + '\n')
    print(f'Extracted {OUT}')
    return 0


if __name__ == '__main__':
    sys.exit(main())
