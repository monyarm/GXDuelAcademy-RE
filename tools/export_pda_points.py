#!/usr/bin/env python3
"""Extract the PDA screen's marker point tables into src/data/pda_points.json
(committed source data, ROM-derived).  Points are {u8 x, u8 y}.

  markers7   file 0x17F3248, 20 sets of 7 points; _F_080C2BD0 draws one
             sprite per point at (x + 143, y + 34), the set picked by a
             PdaScreen field (set 0 also places the cursor).
  sizes      file 0x17F33C8, 8 u16, read by _F_080C4E78 (meaning not traced).
  order      file 0x17F33D8, 8 u16: the order _F_080C4E78 visits the points.
  markers8   file 0x17F33E8, 15 sets of 8 points, drawn by _F_080C4E78 at
             (x + 121, y + 100), the set picked by the same PdaScreen field.
Never overwrites unless --force."""

import json
import os
import re
import struct
import sys

sys.path.insert(0, os.path.dirname(os.path.abspath(__file__)))

from gxda import paths, rom  # noqa: E402

OUT = os.path.join(paths.DATA_DIR, 'pda_points.json')
MARKERS7, MARKERS7_END = 0x17F3248, 0x17F3360    # character bio pointers follow
SIZES, ORDER, MARKERS8, MARKERS8_END = 0x17F33C8, 0x17F33D8, 0x17F33E8, 0x17F34D8
COUNT7, COUNT8 = 7, 8


def points(a: int, end: int, n: int) -> list:
    pts = [list(p) for p in struct.iter_unpack('<2B', rom.read(a, end - a))]
    return [pts[i:i + n] for i in range(0, len(pts), n)]


def extract() -> dict:
    return {'markers7': points(MARKERS7, MARKERS7_END, COUNT7),
            'sizes': list(struct.unpack('<8H', rom.read(SIZES, 16))),
            'order': list(struct.unpack('<8H', rom.read(ORDER, 16))),
            'markers8': points(MARKERS8, MARKERS8_END, COUNT8)}


def main() -> int:
    if os.path.exists(OUT) and '--force' not in sys.argv:
        return 0
    text = json.dumps(extract(), indent=1)
    with open(OUT, 'w', encoding='utf-8') as f:   # one point per line
        f.write(re.sub(r'\[\s+(\d+),\s+(\d+)\s+\]', r'[\1, \2]', text) + '\n')
    print(f'Extracted {OUT}')
    return 0


if __name__ == '__main__':
    sys.exit(main())
