#!/usr/bin/env python3
"""Generate pda_markers7.S (file 0x17F3248) and pda_markers8.S (file
0x17F33C8..0x17F34D8) from src/data/pda_points.json; layout in
export_pda_points.py.  Labels keep their table_<OFFSET> names."""

import json
import os
import sys

sys.path.insert(0, os.path.dirname(os.path.abspath(__file__)))

from gxda import cdata, paths  # noqa: E402

from export_pda_points import OUT as JSON  # noqa: E402


def flat(sets) -> list:
    return [v for s in sets for p in s for v in p]


def main() -> int:
    with open(JSON, encoding='utf-8') as f:
        data = json.load(f)
    cd7 = cdata.CData().label('table_17F3248').bytes(flat(data['markers7']))
    cd8 = cdata.CData().label('table_17F33C8').hwords16(data['sizes']).label('table_17F33D8').hwords16(data['order'])
    cd8.label('table_17F33E8').bytes(flat(data['markers8']))
    os.makedirs(paths.generated('c_src'), exist_ok=True)
    for rel, cd in (('c_src/pda_markers7.c', cd7), ('c_src/pda_markers8.c', cd8)):
        with open(paths.generated(rel), 'w', encoding='utf-8') as f:
            f.write(cd.render('format_pda_points.py'))
    return 0


if __name__ == '__main__':
    sys.exit(main())
