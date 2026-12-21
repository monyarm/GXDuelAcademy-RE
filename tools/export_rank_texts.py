#!/usr/bin/env python3
"""Extract the rank evaluation messages into src/data/rank_texts.json (committed source data,
ROM-derived): {"up": [...], "same": [...], "down": [...]}, the text-pool id shown for
each new rank (0..13) when it rose, stayed the same or fell (rankAndDormEvaluationSm;
0 = no message).

ROM: file 0x17D70D0, three u16 tables of 14 entries in the order up, same, down
(the code picks up when the old rank number is above the new one).  Never
overwrites unless --force."""

import json
import os
import struct
import sys

sys.path.insert(0, os.path.dirname(os.path.abspath(__file__)))

from gxda import paths, rom  # noqa: E402

OUT = os.path.join(paths.DATA_DIR, 'rank_texts.json')
START, RANKS, KINDS = 0x17D70D0, 14, ('up', 'same', 'down')


def extract() -> dict:
    ids = struct.unpack(f'<{RANKS * len(KINDS)}H', rom.read(START, 2 * RANKS * len(KINDS)))
    return {k: list(ids[i * RANKS:(i + 1) * RANKS]) for i, k in enumerate(KINDS)}


def main() -> int:
    if os.path.exists(OUT) and '--force' not in sys.argv:
        return 0
    with open(OUT, 'w', encoding='utf-8') as f:
        f.write('{\n' + ',\n'.join(f' "{k}": {json.dumps(v)}' for k, v in extract().items()) + '\n}\n')
    print(f'Extracted {OUT}')
    return 0


if __name__ == '__main__':
    sys.exit(main())
