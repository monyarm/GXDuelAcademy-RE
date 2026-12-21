#!/usr/bin/env python3
"""Extract the duel-field position tables into src/data/field_positions.json
(committed source data, ROM-derived): {"tables": [table, ...], "sequence": [...]}.

ROM: file 0x17D6440 (after 2 bytes of alignment padding), read by the field
drawing code at 0x0807A000..0x08085000 (_F_0807AF34, _F_0807CE98,
_F_0807DFB0, _F_0807F888, ...): 10 tables of {s32 x, s32 y} screen points
in rows (row index * row length + column, e.g. player / opponent rows of
15 zones, or 4 rows of 9), each table = [[[x, y], ...], ...] rows; then
`sequence`, 24 u32 (_F_080846FC, indexed by a 4-bit counter).
Never overwrites unless --force."""

import json
import os
import re
import struct
import sys

sys.path.insert(0, os.path.dirname(os.path.abspath(__file__)))

from gxda import paths, rom  # noqa: E402

OUT = os.path.join(paths.DATA_DIR, 'field_positions.json')
START = 0x17D6440
# (rows, points per row) of each table in ROM order (row lengths from the
# readers' index arithmetic)
ZONES, GRID = (2, 15), (4, 9)
SHAPES = [ZONES, ZONES, GRID, ZONES, ZONES, GRID, GRID, ZONES, ZONES, GRID]
SEQUENCE_LEN = 24


def extract() -> dict:
    tables, a = [], START
    for rows, cols in SHAPES:
        pts = list(struct.iter_unpack('<2i', rom.read(a, 8 * rows * cols)))
        tables.append([[list(p) for p in pts[r * cols:(r + 1) * cols]] for r in range(rows)])
        a += 8 * rows * cols
    seq = list(struct.unpack(f'<{SEQUENCE_LEN}I', rom.read(a, 4 * SEQUENCE_LEN)))
    return {'tables': tables, 'sequence': seq}


def main() -> int:
    if os.path.exists(OUT) and '--force' not in sys.argv:
        return 0
    data = extract()
    with open(OUT, 'w', encoding='utf-8') as f:   # one point per line pair
        text = json.dumps(data, indent=1)
        f.write(re.sub(r'\[\s+(-?\d+),\s+(-?\d+)\s+\]', r'[\1, \2]', text) + '\n')
    print(f'Extracted {OUT}')
    return 0


if __name__ == '__main__':
    sys.exit(main())
