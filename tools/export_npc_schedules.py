#!/usr/bin/env python3
"""Extract where each character stays into src/data/npc_schedules.json
(committed source data, ROM-derived).

ROM: file 0x13F6020 (after the event scripts; _F_080CC45C), rows of one
byte per character in characters.json order: row r, byte c = the room code
of character id c (0 = not placed; column 0 unused).  The row comes from the selector at 0x17D7504, 96 bytes
equal to index + 2 (built from it on rebuild), indexed by
state * 24 + sunday * 12 + period * 4 + variant (state: 0/3 by flag 65,
1, 2; variant: random 0-3).  JSON: {"unused": [row 0, row 1], "schedules":
{"<state>/<weekday|sunday>/<period>/<variant>": row}}, a row being
{character: room} (character / room enum names, numbers when unnamed).
Never overwrites unless --force."""

import json
import os
import sys

sys.path.insert(0, os.path.dirname(os.path.abspath(__file__)))

from gxda import characters, paths, rom  # noqa: E402
from gxda.events import enums  # noqa: E402

OUT = os.path.join(paths.DATA_DIR, 'npc_schedules.json')
TABLE, ROW, FIRST_SELECTED = 0x13F6020, len(characters.load()), 2
SELECTOR, STATES, DAYS, VARIANTS = 0x17D7504, 4, ['weekday', 'sunday'], 4


def keys(periods: list) -> list:
    return [f'{s}/{d}/{p}/{v}' for s in range(STATES) for d in DAYS for p in periods for v in range(VARIANTS)]


def periods() -> list:
    return [n for v, n in sorted(enums()['period'][0].items()) if n != 'current_period']


def extract() -> dict:
    en = enums()
    chars, rooms = en['character'][0], en['room'][0]
    sel = rom.read(SELECTOR, len(keys(periods())))
    assert list(sel) == [i + FIRST_SELECTED for i in range(len(sel))]

    def row(r):
        data = rom.read(TABLE + ROW * r, ROW)
        assert data[0] == 0
        return {chars.get(c, c): rooms.get(v, v) for c, v in enumerate(data) if v}
    return {'unused': [row(r) for r in range(FIRST_SELECTED)],
            'schedules': {k: row(FIRST_SELECTED + i) for i, k in enumerate(keys(periods()))}}


def main() -> int:
    if os.path.exists(OUT) and '--force' not in sys.argv:
        return 0
    d = extract()
    lines = ['{', ' "unused": [' + ', '.join(json.dumps(r) for r in d['unused']) + '],', ' "schedules": {']
    lines.append(',\n'.join(f'  {json.dumps(k)}: {json.dumps(v)}' for k, v in d['schedules'].items()))
    lines += [' }', '}']
    with open(OUT, 'w', encoding='utf-8') as f:
        f.write('\n'.join(lines) + '\n')
    print(f'Extracted {OUT}')
    return 0


if __name__ == '__main__':
    sys.exit(main())
