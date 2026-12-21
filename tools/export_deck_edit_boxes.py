#!/usr/bin/env python3
"""Extract the deck-edit highlight boxes into src/data/deck_edit_boxes.json
(committed source data, ROM-derived): {"columns": [...], "boxes": [[[tile, x, y,
attr], ...], ...]}.

ROM: file 0x17EFA54: 12 u16 column x positions (the code reads from the
third on, 0x17EFA58, by column; _F_080B86A8), then 8 boxes of {u32 piece
count, 4 x u32 {bits 0-7 tile, 8-11 x, 12-15 y, 16-31 map attributes}}
(0x17EFA6C: three variants for the other columns, 0x17EFABC: three for
column 0; one spare each), drawn into the BG map by F_080E2DF4.
Never overwrites unless --force."""

import json
import os
import struct
import sys

sys.path.insert(0, os.path.dirname(os.path.abspath(__file__)))

from gxda import paths, rom  # noqa: E402

OUT = os.path.join(paths.DATA_DIR, 'deck_edit_boxes.json')
START, BOXES, END = 0x17EFA54, 0x17EFA6C, 0x17EFB0C
PIECES = 4


def extract() -> dict:
    cols = list(struct.unpack('<12H', rom.read(START, BOXES - START)))
    boxes = []
    for a in range(BOXES, END, 4 + 4 * PIECES):
        n = struct.unpack('<I', rom.read(a, 4))[0]
        ps = [struct.unpack('<BBH', rom.read(a + 4 + 4 * k, 4)) for k in range(PIECES)]
        assert all(p == (0, 0, 0) for p in ps[n:])
        boxes.append([[t, xy & 15, xy >> 4, attr] for t, xy, attr in ps[:n]])
    return {'columns': cols, 'boxes': boxes}


def main() -> int:
    if os.path.exists(OUT) and '--force' not in sys.argv:
        return 0
    d = extract()
    with open(OUT, 'w', encoding='utf-8') as f:
        f.write('{\n "columns": ' + json.dumps(d['columns']) + ',\n "boxes": [\n'
                + ',\n'.join('  ' + json.dumps(b) for b in d['boxes']) + '\n ]\n}\n')
    print(f'Extracted {OUT}')
    return 0


if __name__ == '__main__':
    sys.exit(main())
