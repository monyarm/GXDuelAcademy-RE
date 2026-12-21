#!/usr/bin/env python3
"""Extract the class ranking simulation tables into src/data/student_ranking.json
(committed source data, ROM-derived).

_F_080CA5B0 (from the ranking screen set up by _F_080CA71C, called from the room
state machine's rank and dorm evaluation, EventShowTestResults) fills the 150 scores the
player is ranked among (the caller passes 150):
  - "histogram" (file 0x17D73F8, one u8 per 10-point bin 0..49): that many random
    students score rand() % 10 + 10 * bin in the bin;
  - "scores" (file 0x17D742A, u16 lo/hi pairs by slot): slots 1..14 are the named
    students, each scoring lo + rand() % (hi - lo + 1); F_080CA50C maps a slot to its
    character id (1..7 the same, then 12, 13, 14, 15, 17, 19 or 20 by flag 10, ...).
    Slot 0 is not read (the player's own score comes from the exam).
The slot count is derived from the histogram total: 150 - sum(histogram) - 1 (the
player).  Never overwrites unless --force."""

import json
import os
import struct
import sys

sys.path.insert(0, os.path.dirname(os.path.abspath(__file__)))

from gxda import paths, rom  # noqa: E402

OUT = os.path.join(paths.DATA_DIR, 'student_ranking.json')
HISTOGRAM, BINS, SCORES, STUDENTS = 0x17D73F8, 50, 0x17D742A, 150


def extract() -> dict:
    hist = list(rom.read(HISTOGRAM, BINS))
    assert HISTOGRAM + BINS == SCORES
    slots = STUDENTS - sum(hist)    # the named students plus the unread slot 0
    pairs = struct.unpack(f'<{2 * slots}H', rom.read(SCORES, 4 * slots))
    return {'histogram': hist, 'scores': [list(pairs[i:i + 2]) for i in range(0, len(pairs), 2)]}


def main() -> int:
    if os.path.exists(OUT) and '--force' not in sys.argv:
        return 0
    d = extract()
    with open(OUT, 'w', encoding='utf-8') as f:
        f.write('{\n "histogram": ' + json.dumps(d['histogram']) + ',\n "scores": [\n'
                + ',\n'.join('  ' + json.dumps(p) for p in d['scores']) + '\n ]\n}\n')
    print(f'Extracted {OUT}')
    return 0


if __name__ == '__main__':
    sys.exit(main())
