#!/usr/bin/env python3
"""Extract the duel-field zone/grid maps into src/data/field_grid.json
(committed source data, ROM-derived): {"cells": [player rows of 15 [col, row]],
"grid": [4 rows of 9 [zone, player]]}.

ROM: file 0x17D5F74, 2 x 15 {s32 col, s32 row}: the grid cell of each zone
(index player * 15 + zone; _F_08009EE8, _F_08009F5C, _F_08009FA8,
_F_08009FE4, _F_0800A10C), then file 0x17D6064, 4 x 9 {s32 zone, s32
player}: the zone in each grid cell (row * 9 + column; _F_08009D78), -1 for
none.  The second is the first inverted except cell (0, 2), zone 14 with
player -1.  Never overwrites unless --force."""

import json
import os
import re
import struct
import sys

sys.path.insert(0, os.path.dirname(os.path.abspath(__file__)))

from gxda import paths, rom  # noqa: E402

OUT = os.path.join(paths.DATA_DIR, 'field_grid.json')
CELLS, GRID = 0x17D5F74, 0x17D6064
PLAYERS, ZONES, ROWS, COLS = 2, 15, 4, 9


def extract() -> dict:
    cells = [list(p) for p in struct.iter_unpack('<2i', rom.read(CELLS, 8 * PLAYERS * ZONES))]
    grid = [list(p) for p in struct.iter_unpack('<2i', rom.read(GRID, 8 * ROWS * COLS))]
    return {'cells': [cells[p * ZONES:(p + 1) * ZONES] for p in range(PLAYERS)],
            'grid': [grid[r * COLS:(r + 1) * COLS] for r in range(ROWS)]}


def main() -> int:
    if os.path.exists(OUT) and '--force' not in sys.argv:
        return 0
    text = json.dumps(extract(), indent=1)
    with open(OUT, 'w', encoding='utf-8') as f:   # one pair per line
        f.write(re.sub(r'\[\s+(-?\d+),\s+(-?\d+)\s+\]', r'[\1, \2]', text) + '\n')
    print(f'Extracted {OUT}')
    return 0


if __name__ == '__main__':
    sys.exit(main())
