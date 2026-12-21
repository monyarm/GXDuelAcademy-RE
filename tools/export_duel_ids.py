#!/usr/bin/env python3
"""Extract the story-duel id table into src/data/duel_ids.json (committed source data,
ROM-derived): one [type, value, n] per duel id (the u16 at the start of
each 516-byte story-duel record at 0x17F4738).  _F_080A0708 passes type
and value on to F_08006DD8 (with the duel id itself for type 2, n for
types 3-5); seen types are 2 (value looks like a character id), 3 and 5.
Meaning not confirmed.

ROM (file offsets): 0x142C760 one u16 per id = halfword index of its pair
in 0x142C88C; pairs {u16 type << 12 | value, u16 n}; consecutive ids with
the same entry share one pair (derived on rebuild).  Zero padding aligns
the index start and the pairs end to 16 bytes.  Never overwrites unless --force."""

import json
import os
import struct
import sys

sys.path.insert(0, os.path.dirname(os.path.abspath(__file__)))

from gxda import paths, rom  # noqa: E402

OUT = os.path.join(paths.DATA_DIR, 'duel_ids.json')
INDEX, PAIRS = 0x142C760, 0x142C88C


def extract() -> list:
    idx = struct.unpack(f'<{(PAIRS - INDEX) // 2}H', rom.read(INDEX, PAIRS - INDEX))
    n = max(idx) + 2
    pairs = struct.unpack(f'<{n}H', rom.read(PAIRS, 2 * n))
    return [[pairs[i] >> 12, pairs[i] & 0xFFF, pairs[i + 1]] for i in idx]


def main() -> int:
    if os.path.exists(OUT) and '--force' not in sys.argv:
        return 0
    with open(OUT, 'w', encoding='utf-8') as f:
        f.write('[\n' + ',\n'.join(f' {e}' for e in extract()) + '\n]\n')
    return 0


if __name__ == '__main__':
    sys.exit(main())
